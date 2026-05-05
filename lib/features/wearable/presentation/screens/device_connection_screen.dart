import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';
import '../providers/wearable_provider.dart';

class DeviceConnectionScreen extends StatefulWidget {
  const DeviceConnectionScreen({super.key});

  @override
  State<DeviceConnectionScreen> createState() => _DeviceConnectionScreenState();
}

class _DeviceConnectionScreenState extends State<DeviceConnectionScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkPermissionsAndScan();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _checkPermissionsAndScan() async {
    Map<Permission, PermissionStatus> statuses = {};
    try {
      statuses = await [
        Permission.bluetoothScan,
        Permission.bluetoothConnect,
        Permission.location,
      ].request();
    } catch (e) {
      debugPrint('Permission request failed (likely web): $e');
    }

    if (statuses[Permission.bluetoothScan]?.isGranted == true || statuses[Permission.location]?.isGranted == true) {
      if (mounted) {
        context.read<WearableProvider>().startScan();
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Permissions required to scan for Bluetooth devices.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final wearableProvider = context.watch<WearableProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Connect Wearable'),
        actions: [
          if (wearableProvider.isScanning)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                ),
              ),
            )
          else
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () => wearableProvider.startScan(),
            )
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24.0),
            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            child: Column(
              children: [
                AnimatedBuilder(
                  animation: _animationController,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: wearableProvider.isScanning ? 1.0 + (_animationController.value * 0.2) : 1.0,
                      child: Icon(
                        Icons.watch,
                        size: 80,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                Text(
                  wearableProvider.isScanning ? 'Scanning for nearby devices...' : 'Ready to connect',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          if (wearableProvider.error != null)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                wearableProvider.error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
                textAlign: TextAlign.center,
              ),
            ),
          Expanded(
            child: wearableProvider.devices.isEmpty && !wearableProvider.isScanning
                ? const Center(child: Text('No devices found.'))
                : ListView.builder(
                    itemCount: wearableProvider.devices.length,
                    itemBuilder: (context, index) {
                      final device = wearableProvider.devices[index];
                      return ListTile(
                        leading: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surfaceVariant,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.bluetooth),
                        ),
                        title: Text(device.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('Signal: ${device.rssi} dBm'),
                        trailing: ElevatedButton(
                          onPressed: device.isConnected
                              ? () {
                                  wearableProvider.disconnectDevice(device.id);
                                }
                              : () async {
                                  final success = await wearableProvider.connectToDevice(device.id);
                                  if (success && mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('Connected to ${device.name}')),
                                    );
                                    context.pop();
                                  }
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: device.isConnected ? Colors.red : Theme.of(context).colorScheme.primary,
                          ),
                          child: Text(device.isConnected ? 'Disconnect' : 'Connect'),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
