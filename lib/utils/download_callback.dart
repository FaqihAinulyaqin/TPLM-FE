@pragma('vm:entry-point')
class AppDownloadCallback {
  @pragma('vm:entry-point')
  static void callback(String id, int status, int progress) {
    print('=== Download Callback ===');
    print('Download ID: $id');
    print(
      'Status: $status (0=unknown, 1=running, 2=success, 3=failed, 4=paused, 5=cancelled)',
    );
    print('Progress: $progress%');
    print('======================');
  }
}
