class ApiResponse<T> {
  final bool isSuccess;
  final String message;
  final T? data;
  final dynamic error;

  ApiResponse({required this.isSuccess, required this.message, this.data, this.error});

  factory ApiResponse.initial() {
    return ApiResponse(isSuccess: false, message: '', data: null);
  }

  factory ApiResponse.success({String message = 'Success', T? data}) {
    return ApiResponse(isSuccess: true, message: message, data: data);
  }

  factory ApiResponse.failure({required String message, dynamic error}) {
    return ApiResponse(isSuccess: false, message: message, error: error);
  }
}
