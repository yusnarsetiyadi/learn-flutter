import 'dart:io';

import 'package:dio/dio.dart';
import 'package:get/get.dart' as _get;

import '../routes/app_routes.dart';

abstract class NetworkExceptions {
  static String handleResponse(Response response) {
    int statusCode = response?.statusCode ?? 0;
    switch (statusCode) {
      case 400:
      case 401:
      case 403:
        _get.Get.offAllNamed(Routes.LOGIN);
        return "Permintaan tidak diizinkan";
      // break;
      case 404:
        return "Tidak ditemukan";
      // break;
      case 409:
        return "Terjadi kesalahan karena adanya konflik";
      // break;
      case 408:
        return "Permintaan koneksi timeout";
      // break;
      case 500:
        return "Internal Server Error";
      // break;
      case 503:
        return "Layanan tidak tersedia";
      // break;
      default:
        // /*return null;*/ return "Menerima kode status yang tidak valid";
        return "Kode status HTTP tidak dikenali: $statusCode";
    }
  }

  static String getDioException(error) {
    if (error is Exception) {
      try {
        var errorMessage = "";
        if (error is DioError) {
          switch (error.type) {
            case DioErrorType.cancel:
              errorMessage = "Permintaan Dibatalkan";
              break;
            case DioErrorType.connectTimeout:
              errorMessage = "Permintaan koneksi timeout";
              break;
            case DioErrorType.other:
              errorMessage = "Tidak ada koneksi internet";
              break;
            case DioErrorType.receiveTimeout:
              errorMessage =
                  "Waktu habis dalam mengirim permintaan ke server API";
              break;
            case DioErrorType.response:
              errorMessage = NetworkExceptions.handleResponse(error.response);
              break;
            case DioErrorType.sendTimeout:
              errorMessage =
                  "Waktu habis dalam mengirim permintaan ke server API";
              break;
          }
        } else if (error is SocketException) {
          errorMessage = "Tidak ada koneksi internet";
        } else {
          /*return null;*/
          return errorMessage = "Terjadi kesalahan yang tidak terduga";
        }
        return errorMessage;
      } on FormatException {
        /*return null;*/ return "Terjadi kesalahan yang tidak terduga";
      } catch (_) {
        /*return null;*/ return "Terjadi kesalahan yang tidak terduga";
      }
    } else {
      if (error.toString().contains("is not a subtype of")) {
        /*return null;*/ return "Tidak dapat memproses data";
      } else {
        /*return null;*/ return "Terjadi kesalahan yang tidak terduga";
      }
    }
  }
}
