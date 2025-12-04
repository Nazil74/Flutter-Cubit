import 'package:backend_flutter/models/student.dart';
import 'package:backend_flutter/repository/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
// Import DioException (Anda perlu package 'dio' di pubspec.yaml dan mengimpornya)
// Jika AuthRepository Anda melempar DioException, Anda harus tahu tipe exception-nya.
// Di sini kita asumsikan Anda perlu mengimpor 'package:dio/dio.dart';
// Karena saya tidak melihatnya, saya akan menggunakan 'Object' dan melakukan casting.

part 'create_user_state.dart';
part 'create_user_cubit.freezed.dart';

class CreateUserCubit extends Cubit<CreateUserState> {
  final AuthRepository _authRepository;

  CreateUserCubit(this._authRepository) : super(const CreateUserState.initial());

  Future<void> createUser({
    required String nama,
    required String username,
    required String password,
  }) async {
    emit(const CreateUserState.loading());

    try {
      final result = await _authRepository.createUser(
        nama: nama,
        username: username,
        password: password,
      );

      final dataUser = result['dataUser'];
      emit(CreateUserState.success(dataUser: dataUser));
    } catch (e) {
      // 1. Definisikan pesan default
      String errorMessage = e.toString();

      // 2. DETEKSI DIOEXCEPTION DAN STATUS CODE 409
      // Asumsi AuthRepository melempar DioException. Anda perlu tahu bagaimana
      // DioException di-handle di repository. Jika repository melemparnya,
      // kita bisa cek langsung di sini (dengan asumsi Anda mengimpor Dio).
      
      // Jika DioException tidak bisa diakses, Anda harus memodifikasi
      // AuthRepository untuk melempar exception yang lebih spesifik.

      // CONTOH KODE JIKA ANDA BISA MENGAKSES DIOEXCEPTION:
      /*
      if (e is DioException) {
        if (e.response?.statusCode == 409) {
          // Pesan khusus untuk konflik (Username sudah ada)
          errorMessage = "Username sudah terdaftar. Silakan gunakan yang lain.";
        } else if (e.response != null && e.response!.data != null) {
          // Coba ambil pesan error dari response body (jika ada)
          errorMessage = e.response!.data.toString();
        } else {
          // Pesan error Dio lainnya
          errorMessage = "Kesalahan jaringan atau server tidak merespons.";
        }
      }
      */
      
      // Karena keterbatasan, kita fokus pada pesan error 409 yang sudah muncul
      // dan menangani casting-nya secara umum (ini mungkin perlu disesuaikan):
      
      // Jika error message Anda mengandung 'status code of 409'
      if (e.toString().contains('status code of 409')) {
         errorMessage = "Username sudah terdaftar. Silakan gunakan username lain.";
      } else if (e.toString().contains('400')) {
          errorMessage = "Format data tidak valid. Periksa kembali input Anda.";
      }
      
      // 3. Emit error dengan pesan yang sudah ditingkatkan
      emit(CreateUserState.error(errorMessage));
    }
  }
}