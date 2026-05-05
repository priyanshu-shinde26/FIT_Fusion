import '../../../../core/usecases/usecase.dart';
import '../entities/wearable_device.dart';
import '../repositories/wearable_repository.dart';

class ScanDevicesUseCase {
  final WearableRepository repository;

  ScanDevicesUseCase(this.repository);

  Stream<List<WearableDevice>> call() {
    return repository.scanForDevices();
  }
}
