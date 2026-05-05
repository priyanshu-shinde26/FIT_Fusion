import 'package:equatable/equatable.dart';

class WearableDevice extends Equatable {
  final String id;
  final String name;
  final int rssi; // Signal strength
  final bool isConnected;

  const WearableDevice({
    required this.id,
    required this.name,
    required this.rssi,
    this.isConnected = false,
  });

  WearableDevice copyWith({
    String? id,
    String? name,
    int? rssi,
    bool? isConnected,
  }) {
    return WearableDevice(
      id: id ?? this.id,
      name: name ?? this.name,
      rssi: rssi ?? this.rssi,
      isConnected: isConnected ?? this.isConnected,
    );
  }

  @override
  List<Object?> get props => [id, name, rssi, isConnected];
}
