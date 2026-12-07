class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.255.79.11:8000',
  );

  static const String profile = '$baseUrl/profile';
}