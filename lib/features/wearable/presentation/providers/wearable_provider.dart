import 'dart:async';
import 'package:flutter/material.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/wearable_device.dart';
import '../../domain/repositories/wearable_repository.dart';
import '../../domain/usecases/connect_device_usecase.dart';
import '../../domain/usecases/scan_devices_usecase.dart';

class WearableProvider extends ChangeNotifier {
  final ScanDevicesUseCase scanDevicesUseCase;
  final ConnectDeviceUseCase connectDeviceUseCase;
  final WearableRepository wearableRepository;

  WearableProvider({
    required this.scanDevicesUseCase,
    required this.connectDeviceUseCase,
    required this.wearableRepository,
  }) {
    _initDeviceListener();
  }

  List<WearableDevice> _devices = [];
  WearableDevice? _connectedDevice;
  bool _isScanning = false;
  String? _error;

  List<WearableDevice> get devices => _devices;
  WearableDevice? get connectedDevice => _connectedDevice;
  bool get isScanning => _isScanning;
  String? get error => _error;

  StreamSubscription? _scanSubscription;
  StreamSubscription? _deviceSubscription;

  void _initDeviceListener() {
    _deviceSubscription = wearableRepository.connectedDeviceStream.listen((device) {
      _connectedDevice = device;
      notifyListeners();
    });
  }

  void startScan() {
    _isScanning = true;
    _error = null;
    notifyListeners();

    _scanSubscription?.cancel();
    _scanSubscription = scanDevicesUseCase().listen(
      (scannedDevices) {
        _devices = scannedDevices;
        notifyListeners();
      },
      onError: (e) {
        _error = "Failed to scan: ${e.toString()}";
        _isScanning = false;
        notifyListeners();
      },
      onDone: () {
        _isScanning = false;
        notifyListeners();
      },
    );

    // Stop scanning after 10 seconds automatically
    Future.delayed(const Duration(seconds: 10), () {
      stopScan();
    });
  }

  void stopScan() {
    _isScanning = false;
    _scanSubscription?.cancel();
    notifyListeners();
  }

  Future<bool> connectToDevice(String deviceId) async {
    _error = null;
    notifyListeners();

    final result = await connectDeviceUseCase(deviceId);
    if (result.isSuccess) {
      // _connectedDevice is updated via stream
      return true;
    } else {
      _error = result.failure?.message ?? "Failed to connect";
      notifyListeners();
      return false;
    }
  }

  Future<void> disconnectDevice(String deviceId) async {
    await wearableRepository.disconnectDevice(deviceId);
    // State is updated via stream
  }

  @override
  void dispose() {
    _scanSubscription?.cancel();
    _deviceSubscription?.cancel();
    super.dispose();
  }
}
