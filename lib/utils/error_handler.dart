/// Error handler utilities untuk menampilkan pesan yang lebih user-friendly
class ErrorHandler {
  /// Extract user-friendly error message dari exception
  static String getErrorMessage(
    dynamic error, {
    String defaultMessage = 'Terjadi kesalahan',
  }) {
    final errorString = error.toString();

    // Jika error dimulai dengan "Exception: ", ambil bagian setelahnya
    if (errorString.startsWith('Exception: ')) {
      return errorString.replaceFirst('Exception: ', '').trim();
    }

    // Jika berisi kode status HTTP
    if (errorString.contains('statusCode')) {
      if (errorString.contains('422')) {
        return 'Data tidak valid. Periksa kembali form Anda';
      } else if (errorString.contains('401')) {
        return 'Sesi Anda telah berakhir, silakan login kembali';
      } else if (errorString.contains('403')) {
        return 'Anda tidak memiliki akses ke resource ini';
      } else if (errorString.contains('404')) {
        return 'Resource tidak ditemukan';
      } else if (errorString.contains('500')) {
        return 'Terjadi kesalahan pada server';
      }
    }

    // Jika berisi pesan spesifik
    if (errorString.contains('No route found')) {
      return 'API endpoint tidak ditemukan';
    }

    if (errorString.contains('Connection refused')) {
      return 'Tidak dapat terhubung ke server. Periksa koneksi internet Anda';
    }

    if (errorString.contains('timeout')) {
      return 'Permintaan timeout. Silakan coba lagi';
    }

    if (errorString.contains('SocketException')) {
      return 'Koneksi internet tidak stabil. Silakan coba lagi';
    }

    // Jika masih panjang, potong ke 100 karakter
    if (errorString.length > 100) {
      return 'Terjadi kesalahan. Silakan coba lagi';
    }

    // Return error as-is jika sudah singkat dan user-friendly
    return errorString;
  }

  /// Format pesan untuk snackbar
  static String formatSnackbarMessage(String action, dynamic error) {
    final errorMsg = getErrorMessage(
      error,
      defaultMessage: 'Gagal melakukan operasi',
    );
    return '$action: $errorMsg';
  }
}
