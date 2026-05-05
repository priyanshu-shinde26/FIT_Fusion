import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/wearable_repository.dart';

class ConnectDeviceUseCase implements UseCase<ApiResult<void>, String> {
  final WearableRepository repository;

  ConnectDeviceUseCase(this.repository);

  @override
  Future<ApiResult<void>> call(String deviceId) {
    return repository.connectToDevice(deviceId);
  }
}
