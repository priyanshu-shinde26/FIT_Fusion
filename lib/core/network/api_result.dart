import '../error/failures.dart';

class ApiResult<T> {
  final T? data;
  final Failure? failure;
  final bool isSuccess;

  ApiResult.success(this.data) : failure = null, isSuccess = true;
  ApiResult.failure(this.failure) : data = null, isSuccess = false;
}
