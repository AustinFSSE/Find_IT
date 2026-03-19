import 'package:find_it_full_app/main.dart';
import 'package:find_it_full_app/models/paired_device.dart';
import 'package:find_it_full_app/pages/setup_handle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:permission_handler/permission_handler.dart';

class DevicesPage extends StatefulWidget {
  const DevicesPage({super.key});

  @override
  State<DevicesPage> createState() => _DevicesPageState();
}

class _DevicesPageState extends State<DevicesPage> {
  final List<PairedDevice> _pairedDevices = [];

  void _showAddDeviceSheet() async {
    Map<Permission, PermissionStatus> statuses = await [
      Permission.bluetoothScan,
      Permission.bluetoothConnect,
      Permission.location,
    ].request();

    if (statuses.values.every((status) => status.isGranted)) {
      if (!mounted) return;
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: MyApp.eggshell,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (context) => _BluetoothScanSheet(
          onDevicePaired: (newDevice) {
            setState(() {
              _pairedDevices.add(newDevice);
            });
          },
        ),
      );
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Bluetooth and Location permissions are required')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Devices', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: MyApp.gold,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            onPressed: _showAddDeviceSheet,
          ),
        ],
      ),
      body: _pairedDevices.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.bluetooth, size: 80, color: MyApp.gold.withValues(alpha: 0.3)),
                  const SizedBox(height: 16),
                  const Text(
                    'No devices paired yet',
                    style: TextStyle(color: MyApp.goldShadow, fontSize: 18),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _showAddDeviceSheet,
                    child: const Text('PAIR NEW DEVICE'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _pairedDevices.length,
              itemBuilder: (context, index) {
                final device = _pairedDevices[index];
                return Card(
                  color: MyApp.eggshell,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(color: MyApp.gold, width: 1.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: MyApp.gold,
                      child: Icon(Icons.bluetooth_connected, color: MyApp.eggshell),
                    ),
                    title: Text(
                      device.customName,
                      style: const TextStyle(color: MyApp.gold, fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(device.description, style: const TextStyle(color: MyApp.goldShadow)),
                        Text('Original: ${device.originalName}', 
                             style: TextStyle(fontSize: 10, color: MyApp.goldShadow.withValues(alpha: 0.7))),
                      ],
                    ),
                    trailing: const Icon(Icons.settings, color: MyApp.gold),
                  ),
                );
              },
            ),
    );
  }
}

class _BluetoothScanSheet extends StatefulWidget {
  final Function(PairedDevice) onDevicePaired;

  const _BluetoothScanSheet({required this.onDevicePaired});

  @override
  State<_BluetoothScanSheet> createState() => _BluetoothScanSheetState();
}

class _BluetoothScanSheetState extends State<_BluetoothScanSheet> {
  List<ScanResult> _scanResults = [];
  bool _isScanning = false;

  @override
  void initState() {
    super.initState();
    _startScan();
  }

  void _startScan() async {
    setState(() {
      _isScanning = true;
      _scanResults = [];
    });

    FlutterBluePlus.startScan(timeout: const Duration(seconds: 10));
    
    FlutterBluePlus.scanResults.listen((results) {
      if (mounted) {
        setState(() {
          _scanResults = results;
        });
      }
    });

    await Future.delayed(const Duration(seconds: 10));
    if (mounted) {
      setState(() {
        _isScanning = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Available Devices',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: MyApp.gold),
              ),
              if (_isScanning)
                const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2, color: MyApp.gold),
                )
              else
                IconButton(
                  icon: const Icon(Icons.refresh, color: MyApp.gold),
                  onPressed: _startScan,
                ),
            ],
          ),
          const Divider(),
          Expanded(
            child: _scanResults.isEmpty
                ? const Center(child: Text('Scanning for devices...', style: TextStyle(color: MyApp.goldShadow)))
                : ListView.builder(
                    itemCount: _scanResults.length,
                    itemBuilder: (context, index) {
                      final result = _scanResults[index];
                      final name = result.device.platformName.isNotEmpty ? result.device.platformName : 'Unknown Device';
                      return ListTile(
                        title: Text(name, style: const TextStyle(color: MyApp.gold)),
                        subtitle: Text(result.device.remoteId.str, style: const TextStyle(color: MyApp.goldShadow)),
                        trailing: const Icon(Icons.add, color: MyApp.gold),
                        onTap: () async {
                          final pairedDevice = await Navigator.push<PairedDevice>(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SetupHandlePage(
                                originalName: result.device.platformName,
                                deviceId: result.device.remoteId.str,
                              ),
                            ),
                          );
                          if (pairedDevice != null) {
                            widget.onDevicePaired(pairedDevice);
                            Navigator.pop(context); // Close sheet
                          }
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
