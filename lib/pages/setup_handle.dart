import 'package:find_it_full_app/main.dart';
import 'package:find_it_full_app/models/paired_device.dart';
import 'package:flutter/material.dart';

class SetupHandlePage extends StatefulWidget {
  final String originalName;
  final String deviceId;

  const SetupHandlePage({
    super.key,
    required this.originalName,
    required this.deviceId,
  });

  @override
  State<SetupHandlePage> createState() => _SetupHandlePageState();
}

class _SetupHandlePageState extends State<SetupHandlePage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _handleNameController;
  final TextEditingController _homeNameController = TextEditingController();
  final TextEditingController _roomController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _zoneNameController = TextEditingController();
  final TextEditingController _installedByController = TextEditingController();
  final TextEditingController _voicePhrasesController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  String _zoneType = 'Kitchen';
  String _priorityLevel = 'Medium';
  String _batteryType = 'AA battery';
  bool _isMedicationZone = false;

  @override
  void initState() {
    super.initState();
    _handleNameController = TextEditingController(text: widget.originalName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Setup New Handle', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: MyApp.gold,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionHeader('General Information'),
              _buildTextField(_handleNameController, 'Handle Name', 'e.g. Spice Handle – Upper Left'),
              _buildTextField(_homeNameController, 'Home Name', 'e.g. Mom\'s Kitchen'),
              
              const SizedBox(height: 24),
              _buildSectionHeader('Location Details'),
              _buildTextField(_roomController, 'Room', 'e.g. Kitchen'),
              _buildTextField(_locationController, 'Cabinet/Drawer Location', 'e.g. Upper left cabinet next to stove'),
              
              const SizedBox(height: 24),
              _buildSectionHeader('Zone Settings'),
              _buildTextField(_zoneNameController, 'Zone Name', 'e.g. Spices & Seasonings'),
              _buildDropdown('Zone Type', ['Kitchen', 'Bedroom', 'Bathroom', 'Living Room', 'Other'], (val) {
                setState(() => _zoneType = val!);
              }, _zoneType),
              
              SwitchListTile(
                title: const Text('Is this a Medication Zone?', style: TextStyle(color: MyApp.gold)),
                value: _isMedicationZone,
                onChanged: (val) => setState(() => _isMedicationZone = val),
                activeColor: MyApp.gold,
                contentPadding: EdgeInsets.zero,
              ),

              const SizedBox(height: 24),
              _buildSectionHeader('Installation & Power'),
              _buildTextField(_installedByController, 'Installed By', 'e.g. Adult child'),
              _buildDropdown('Battery Type', ['AA battery', 'AAA battery', 'CR2032', 'Rechargeable'], (val) {
                setState(() => _batteryType = val!);
              }, _batteryType),

              const SizedBox(height: 24),
              _buildSectionHeader('Preferences'),
              _buildTextField(_voicePhrasesController, 'Voice Phrases (comma separated)', 'e.g. Find spices; find seasonings'),
              _buildDropdown('Priority Level', ['Low', 'Medium', 'High'], (val) {
                setState(() => _priorityLevel = val!);
              }, _priorityLevel),
              _buildTextField(_notesController, 'Notes', 'Any additional details...', maxLines: 3),

              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final pairedDevice = PairedDevice(
                      id: widget.deviceId,
                      originalName: widget.originalName,
                      customName: _handleNameController.text,
                      description: _notesController.text.isNotEmpty 
                          ? _notesController.text 
                          : 'Located in ${_roomController.text}',
                    );
                    Navigator.pop(context, pairedDevice);
                  }
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 56),
                ),
                child: const Text('COMPLETE SETUP'),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: const TextStyle(
              color: MyApp.goldShadow,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          const Divider(color: MyApp.gold, thickness: 1),
        ],
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, String hint, {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Required';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildDropdown(String label, List<String> items, ValueChanged<String?> onChanged, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(labelText: label),
        items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
        onChanged: onChanged,
      ),
    );
  }
}
