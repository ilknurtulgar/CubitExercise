class Result<T> {
  final bool success;
  final String? message;
  final T? data;

  Result._({required this.success, this.message, this.data});

  factory Result.success({T? data, String? message}) =>
      Result._(success: true, message: message, data: data);

  factory Result.error(String message) =>
      Result._(success: false, message: message);
}
