import 'package:find_it_full_app/main.dart';
import 'package:find_it_full_app/pages/home.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isCreateAccount = false;
  final _formKey = GlobalKey<FormState>();
  
  final _idController = TextEditingController();
  final _passwordController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _checkExistingUser();
  }

  Future<void> _checkExistingUser() async {
    final prefs = await SharedPreferences.getInstance();
    final savedId = prefs.getString('user_id');
    if (savedId != null && mounted) {
      _idController.text = savedId;
    }
  }

  Future<void> _saveUserAndNavigate() async {
    if (_formKey.currentState!.validate()) {
      final prefs = await SharedPreferences.getInstance();
      
      await prefs.setString('user_id', _idController.text);
      
      if (_isCreateAccount) {
        await prefs.setString('first_name', _firstNameController.text);
        await prefs.setString('last_name', _lastNameController.text);
        await prefs.setString('email', _emailController.text);
      }
      
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const MyHomePage()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.location_on_outlined, size: 80, color: MyApp.gold),
                const SizedBox(height: 10),
                const Text(
                  'Find It',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: MyApp.gold,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 40),
                Text(
                  _isCreateAccount ? 'Create Account' : 'Welcome Back',
                  style: const TextStyle(fontSize: 20, color: MyApp.goldShadow),
                ),
                const SizedBox(height: 30),
                if (_isCreateAccount) ...[
                  TextFormField(
                    controller: _firstNameController,
                    decoration: const InputDecoration(
                      labelText: 'First Name',
                      prefixIcon: Icon(Icons.badge_outlined),
                    ),
                    validator: (value) => value!.isEmpty ? 'Please enter your first name' : null,
                  ),
                  const SizedBox(height: 15),
                  TextFormField(
                    controller: _lastNameController,
                    decoration: const InputDecoration(
                      labelText: 'Last Name',
                      prefixIcon: Icon(Icons.badge_outlined),
                    ),
                    validator: (value) => value!.isEmpty ? 'Please enter your last name' : null,
                  ),
                  const SizedBox(height: 15),
                  TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Please enter your email';
                      if (!value.contains('@')) return 'Please enter a valid email';
                      return null;
                    },
                  ),
                  const SizedBox(height: 15),
                ],
                TextFormField(
                  controller: _idController,
                  decoration: const InputDecoration(
                    labelText: 'User ID',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  validator: (value) => value!.isEmpty ? 'Please enter a User ID' : null,
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    prefixIcon: Icon(Icons.lock_outline),
                  ),
                  validator: (value) => value!.length < 6 ? 'Password must be at least 6 characters' : null,
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: _saveUserAndNavigate,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  child: Text(_isCreateAccount ? 'CREATE ACCOUNT' : 'LOGIN'),
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _isCreateAccount = !_isCreateAccount;
                    });
                  },
                  child: Text(
                    _isCreateAccount
                        ? 'Already have an account? Login'
                        : "Don't have an account? Create one",
                    style: const TextStyle(color: MyApp.gold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
