import 'package:flutter/material.dart';
import '../profile/pages/first_page.dart';

class HomePage extends StatefulWidget {
  final String name;
  final String email;
  final String phone;

  const HomePage({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const FirstPage(),
      UserInfoSection(
        name: widget.name,
        email: widget.email,
        phone: widget.phone,
      ),
      const SettingsSection(),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info),
            label: 'User Info',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

class UserInfoSection extends StatelessWidget {
  final String name;
  final String email;
  final String phone;

  const UserInfoSection({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Info'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            elevation: 5,
            child: ListTile(
              leading: const Icon(Icons.person),
              title: Text("Name: $name"),
            ),
          ),
          Card(
            elevation: 5,
            child: ListTile(
              leading: const Icon(Icons.email),
              title: Text("Email: $email"),
            ),
          ),
          Card(
            elevation: 5,
            child: ListTile(
              leading: const Icon(Icons.phone),
              title: Text("Phone: $phone"),
            ),
          ),
        ],
      ),
    );
  }
}

class SettingsSection extends StatelessWidget {
  const SettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: const Center(
        child: Text(
          'Settings Page',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}