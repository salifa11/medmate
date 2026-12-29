import 'package:material_ui/material_ui.dart';

import 'bottom_pages/appointments_page.dart';
import 'bottom_pages/health_page.dart';
import 'bottom_pages/home_page.dart';
import 'bottom_pages/medicine_page.dart';
import 'bottom_pages/profile_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  final List<String> _titles = const [
    'Home',
    'Medicine',
    'Appointments',
    'Health',
    'Profile',
  ];

  final List<Widget> lstBottomScreen = const [
    HomePage(),
    MedicinePage(),
    AppointmentsPage(),
    HealthPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // hides the back arrow on the dashboard
        automaticallyImplyLeading: false,
        title: Text(_titles[_selectedIndex]),
      ),
      // IndexedStack keeps each tab's state when you switch tabs
      body: IndexedStack(index: _selectedIndex, children: lstBottomScreen),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF1F4FBF),
        unselectedItemColor: Colors.black87,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.medication_outlined),
            label: 'Medicine',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.event_available),
            label: 'Appointments',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.monitor_heart_outlined),
            label: 'Health',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
