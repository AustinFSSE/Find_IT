import 'package:find_it_full_app/main.dart';
import 'package:find_it_full_app/pages/devices.dart';
import 'package:find_it_full_app/pages/profile.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _currentIndex = 0;

  // Function to change tab, which we can pass down to HomeContent
  void _changeTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      HomeContent(onGetStarted: () => _changeTab(1)),
      const DevicesPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _changeTab,
        selectedItemColor: MyApp.gold,
        unselectedItemColor: MyApp.goldShadow.withValues(alpha: 0.6),
        backgroundColor: MyApp.eggshell,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.bluetooth), label: 'Devices'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  final VoidCallback onGetStarted;
  const HomeContent({super.key, required this.onGetStarted});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(35),
              decoration: BoxDecoration(
                color: MyApp.eggshell,
                border: Border.all(color: MyApp.gold, width: 1),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: MyApp.gold.withValues(alpha: 0.4),
                    blurRadius: 8,
                    offset: const Offset(2, 4),
                  ),
                ],
              ),
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(Icons.location_on_outlined, size: 50, color: MyApp.gold),
                    SizedBox(width: 15),
                    Text(
                      'Find It',
                      style: TextStyle(
                        color: MyApp.gold,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                children: [
                  const Text(
                    'Your personal assistant for tracking and managing smart handles.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: MyApp.goldShadow, fontSize: 18),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: onGetStarted,
                    child: const Text('GET STARTED'),
                  ),
                ],
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
