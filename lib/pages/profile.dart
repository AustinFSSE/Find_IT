import 'package:find_it_full_app/main.dart';
import 'package:find_it_full_app/pages/login.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String _firstName = '';
  String _lastName = '';
  String _email = '';
  String _userId = '';

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _firstName = prefs.getString('first_name') ?? 'N/A';
      _lastName = prefs.getString('last_name') ?? 'N/A';
      _email = prefs.getString('email') ?? 'N/A';
      _userId = prefs.getString('user_id') ?? 'N/A';
    });
  }

  Future<void> _logout() async {
    // We can choose to clear prefs or just navigate back
    // final prefs = await SharedPreferences.getInstance();
    // await prefs.clear(); 
    
    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: MyApp.gold,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: MyApp.gold,
              child: Icon(Icons.person, size: 50, color: MyApp.eggshell),
            ),
            const SizedBox(height: 20),
            Text(
              '$_firstName $_lastName',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: MyApp.gold),
            ),
            Text(
              _email,
              style: const TextStyle(color: MyApp.goldShadow),
            ),
            const SizedBox(height: 30),
            _buildProfileInfoTile(Icons.person_outline, 'User ID', _userId),
            _buildProfileInfoTile(Icons.badge_outlined, 'First Name', _firstName),
            _buildProfileInfoTile(Icons.badge_outlined, 'Last Name', _lastName),
            _buildProfileInfoTile(Icons.email_outlined, 'Email Address', _email),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _logout,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('LOGOUT'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileInfoTile(IconData icon, String label, String value) {
    return ListTile(
      leading: Icon(icon, color: MyApp.gold),
      title: Text(label, style: const TextStyle(color: MyApp.goldShadow, fontSize: 12)),
      subtitle: Text(value, style: const TextStyle(color: MyApp.gold, fontSize: 16, fontWeight: FontWeight.w500)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 10),
    );
  }
}
