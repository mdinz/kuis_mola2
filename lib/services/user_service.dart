import 'dart:convert';
import 'dart:developer' as developer;

import 'package:http/http.dart' as http;

import '../models/user_model.dart';

/// Service untuk mengambil data pengguna dari REST API publik.
class UserService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/users';

  /// Mengambil daftar pengguna menggunakan [http.get] dan mencatat log hasil.
  Future<List<User>> getUsers() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = jsonDecode(response.body) as List<dynamic>;
        final users = jsonData
            .map((item) => User.fromJson(item as Map<String, dynamic>))
            .toList();

        developer.log(
          'Berhasil mengambil ${users.length} data pengguna dari API.',
          name: 'UserService',
        );
        return users;
      } else {
        final message =
            'Gagal memuat data pengguna (Kode Status: ${response.statusCode})';
        developer.log(message, name: 'UserService', level: 900);
        throw Exception(message);
      }
    } catch (e, stackTrace) {
      developer.log(
        'Gagal mengambil data pengguna: $e',
        name: 'UserService',
        error: e,
        stackTrace: stackTrace,
        level: 1000,
      );
      throw Exception('Terjadi kesalahan saat memuat data: $e');
    }
  }
}
