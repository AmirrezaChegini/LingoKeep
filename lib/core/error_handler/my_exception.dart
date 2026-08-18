class MyException implements Exception {
  final String? errorMessage;
  final int? statusCode;

  const MyException({
    this.errorMessage,
    this.statusCode,
  });
}
