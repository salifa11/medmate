import 'package:material_ui/material_ui.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    // After 3 seconds, replace the splash with the onboarding route
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, '/onboarding');
    });

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        // Column stacks the logo and the text vertically
        child: Column(
          mainAxisSize: MainAxisSize.min, // keep the group tight, centered on screen
          children: [
            // Logo image from the assets folder
            Image.asset('assets/images/logo.png', width: 100),
            // Gap between the logo and the text
            const SizedBox(height: 16),
            // App name below the logo
            const Text(
              'MedMate',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}