import '../../../../core/network/api_result.dart';
import '../entities/wearable_device.dart';

abstract class WearableRepository {
  Stream<List<WearableDevice>> scanForDevices();
  Future<ApiResult<void>> connectToDevice(String deviceId);
  Future<ApiResult<void>> disconnectDevice(String deviceId);
  Stream<WearableDevice?> get connectedDeviceStream;
}
