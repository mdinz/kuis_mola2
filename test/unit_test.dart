import 'package:flutter_test/flutter_test.dart';
import 'package:kuis_mola2/helper.dart';

void main() {
  group('formatSalam', () {
    test('mengembalikan teks sapaan untuk input nama normal', () {
      expect(formatSalam('Mahasiswa'), equals('Halo, Mahasiswa'));
    });

    test('melempar ArgumentError apabila input nama kosong', () {
      expect(() => formatSalam(''), throwsArgumentError);
    });
  });
}
