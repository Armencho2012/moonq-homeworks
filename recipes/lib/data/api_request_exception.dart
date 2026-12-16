class ApiRequestException implements Exception {
  final int? statusCode;
  final bool timeout;
  final bool offline;

  const ApiRequestException(
    this.statusCode, {
    this.timeout = false,
    this.offline = false,
  });

  @override
  String toString() =>
      'ApiRequestException(status: $statusCode, timeout: $timeout, offline: $offline)';
}
