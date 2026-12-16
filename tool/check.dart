// Validates catalog.json before pushing: run `dart tool/check.dart` from the repo root.
import 'dart:convert';
import 'dart:io';

const maxBytes = 20 * 1024 * 1024;
final idPattern = RegExp(r'^[a-z0-9-]+$');

void main(List<String> args) {
  final root = args.isEmpty ? '.' : args.first;
  final errors = check(root);
  for (final e in errors) {
    stderr.writeln('✗ $e');
  }
  if (errors.isEmpty) stdout.writeln('✓ catalog.json OK');
  exit(errors.isEmpty ? 0 : 1);
}

List<String> check(String root) {
  final errors = <String>[];
  final Map<String, dynamic> catalog;
  try {
    catalog = jsonDecode(File('$root/catalog.json').readAsStringSync());
  } catch (e) {
    return ['catalog.json không đọc được: $e'];
  }
  if (catalog['version'] != 1) errors.add('version phải là 1');

  final ids = <String>{};
  for (final raw in catalog['spaces'] as List? ?? const []) {
    final space = raw as Map<String, dynamic>;
    final id = space['id'];
    final where = 'space "$id"';
    if (id is! String || !idPattern.hasMatch(id)) {
      errors.add('$where: id chỉ gồm a-z, 0-9, -');
    } else if (!ids.add(id)) {
      errors.add('$where: id bị trùng');
    }
    final version = space['version'];
    if (version is! int || version < 1) {
      errors.add('$where: version phải là số nguyên >= 1');
    }
    if ((space['name'] as String? ?? '').trim().isEmpty) {
      errors.add('$where: thiếu name');
    }

    final images = List<String>.from(space['images'] as List? ?? const []);
    final texts = space['texts'];
    if (texts != null &&
        (texts is! List ||
            texts.any((t) => t is! String || t.trim().isEmpty))) {
      errors.add('$where: texts phải là danh sách các đoạn chữ không rỗng');
    }

    // "audio" is one path or a playlist of paths.
    final rawAudio = space['audio'];
    final audio = rawAudio == null
        ? <String>[]
        : rawAudio is List
        ? List<String>.from(rawAudio)
        : [rawAudio as String];
    if (images.isEmpty && audio.isEmpty) {
      errors.add('$where: cần ít nhất một ảnh hoặc nhạc');
    }

    final credited = <String>{};
    for (final c in space['credits'] as List? ?? const []) {
      final credit = c as Map<String, dynamic>;
      final file = credit['file'];
      if ((credit['source'] as String? ?? '').isEmpty ||
          (credit['license'] as String? ?? '').isEmpty) {
        errors.add('$where: credit của $file thiếu source hoặc license');
      }
      if (file is String) credited.add(file);
    }

    for (final path in [...images, ...audio]) {
      final file = File('$root/$path');
      if (!file.existsSync()) {
        errors.add('$where: không có file $path');
      } else if (file.lengthSync() > maxBytes) {
        errors.add('$where: $path lớn hơn 20 MB');
      }
      if (!credited.contains(path)) {
        errors.add('$where: $path chưa có credits');
      }
    }
  }
  return errors;
}
