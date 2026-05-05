import 'dart:async';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/api_result.dart';
import '../../domain/entities/wearable_device.dart';
import '../../domain/repositories/wearable_repository.dart';

class WearableRepositoryImpl implements WearableRepository {
  final _connectedDeviceController = StreamController<WearableDevice?>.broadcast();
  BluetoothDevice? _currentConnectedDevice;

  @override
  Stream<List<WearableDevice>> scanForDevices() {
    // Start scanning
    FlutterBluePlus.startScan(timeout: const Duration(seconds: 10));

    return FlutterBluePlus.scanResults.map((results) {
      return results.map((result) {
        return WearableDevice(
          id: result.device.remoteId.toString(),
          name: result.device.advName.isNotEmpty ? result.device.advName : 'Unknown Device',
          rssi: result.rssi,
          isConnected: _currentConnectedDevice?.remoteId == result.device.remoteId,
        );
      }).toList();
    });
  }

  @override
  Future<ApiResult<void>> connectToDevice(String deviceId) async {
    try {
      final device = BluetoothDevice.fromId(deviceId);
      await device.connect(timeout: const Duration(seconds: 15));
      
      _currentConnectedDevice = device;
      
      // Listen to connection state changes
      device.connectionState.listen((state) {
        if (state == BluetoothConnectionState.disconnected) {
          _currentConnectedDevice = null;
          _connectedDeviceController.add(null);
        }
      });

      _connectedDeviceController.add(WearableDevice(
        id: device.remoteId.toString(),
        name: device.advName.isNotEmpty ? device.advName : 'Connected Device',
        rssi: 0,
        isConnected: true,
      ));

      return ApiResult.success(null);
    } catch (e) {
      return ApiResult.failure(ServerFailure(e.toString()));
    }
  }

  @override
  Future<ApiResult<void>> disconnectDevice(String deviceId) async {
    try {
      if (_currentConnectedDevice != null && _currentConnectedDevice!.remoteId.toString() == deviceId) {
        await _currentConnectedDevice!.disconnect();
        _currentConnectedDevice = null;
        _connectedDeviceController.add(null);
      }
      return ApiResult.success(null);
    } catch (e) {
      return ApiResult.failure(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<WearableDevice?> get connectedDeviceStream => _connectedDeviceController.stream;
}
