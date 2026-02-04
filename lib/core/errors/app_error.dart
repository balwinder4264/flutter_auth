class AppError implements Exception {
  final String message;
  final int? status;
  final dynamic data;

  AppError(this.message, {this.status, this.data});

  @override
  String toString() => message;
}
