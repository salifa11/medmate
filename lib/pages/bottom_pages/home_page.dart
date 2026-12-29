import 'package:material_ui/material_ui.dart';

import '../../models/dummy_data.dart';
import '../../theme/theme_data.dart';
import '../../widgets/info_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const _bold = TextStyle(fontSize: 16, fontWeight: FontWeight.bold);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Good morning, Salifa', style: _bold),
        const Text('Let’s take care of you today'),
        const SizedBox(height: 14),
        _nextMedication(),
        Row(
          children: [
            Expanded(child: _progressCard()),
            const SizedBox(width: 10),
            Expanded(flex: 2, child: _waterCard()),
          ],
        ),
        _heading('Health summary'),
        Row(
          children: [
            _stat(Icons.favorite_border, '72', 'bpm'),
            const SizedBox(width: 10),
            _stat(Icons.directions_walk, '6.2k', 'steps'),
            const SizedBox(width: 10),
            _stat(Icons.water_drop_outlined, '98', 'mg/dL'),
          ],
        ),
        const InfoCard(
          icon: Icons.medical_services_outlined,
          title: 'Upcoming',
          subtitle: 'Dr. Priya Magar | Cardiology\nTomorrow, 10:30 am',
        ),
        _heading('Quick actions'),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _action(Icons.qr_code_scanner, 'ScanRx', const Color(0xFFBFE6EE)),
            _action(Icons.person_outline, 'Family', const Color(0xFFB7E8C2)),
            _action(
              Icons.smart_toy_outlined,
              'Ask bot',
              const Color(0xFFE6DC9A),
            ),
            _action(Icons.call_outlined, 'SOS', const Color(0xFFDC9CA2)),
          ],
        ),
        _heading('Today’s medication'),
        for (final m in lstMedications)
          InfoCard(
            icon: Icons.medication_outlined,
            title: m.name,
            subtitle: '${m.dose}\n${m.time}',
          ),
      ],
    );
  }

  Widget _heading(String text) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Text(text, style: _bold),
  );

  Widget _stat(IconData icon, String value, String label) => Expanded(
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Icon(icon, color: AppColors.deepBlue),
            Text(value, style: _bold),
            Text(label),
          ],
        ),
      ),
    ),
  );

  Widget _action(IconData icon, String label, Color color) => Column(
    children: [
      CircleAvatar(
        radius: 30,
        backgroundColor: color,
        child: Icon(icon, color: Colors.black),
      ),
      const SizedBox(height: 6),
      Text(label),
    ],
  );

  Widget _nextMedication() => Card(
    color: AppColors.primary,
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.medication, size: 40, color: Colors.white),
            title: Text(
              'Metformin 500 mg',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              'Next: in 2 hours, after meal',
              style: TextStyle(color: Colors.white),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.deepBlue,
                  ),
                  onPressed: () {},
                  child: const Text('Mark taken'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white54,
                    foregroundColor: Colors.black,
                  ),
                  onPressed: () {},
                  child: const Text('Snooze'),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );

  Widget _progressCard() => const Card(
    child: SizedBox(
      height: 110,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 76,
            height: 76,
            child: CircularProgressIndicator(
              value: 0.67,
              strokeWidth: 8,
              color: AppColors.deepBlue,
              backgroundColor: Colors.black12,
            ),
          ),
          Text('67%', style: _bold),
        ],
      ),
    ),
  );

  Widget _waterCard() => const Card(
    child: SizedBox(
      height: 110,
      child: Padding(
        padding: EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Water'),
            Text('1.4 L / 2.5 L', style: _bold),
            SizedBox(height: 8),
            LinearProgressIndicator(
              value: 0.56,
              minHeight: 10,
              color: AppColors.deepBlue,
            ),
          ],
        ),
      ),
    ),
  );
}
