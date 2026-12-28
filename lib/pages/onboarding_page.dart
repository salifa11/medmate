import 'package:material_ui/material_ui.dart';
import '../widgets/my_button_widget.dart';

// StatefulWidget because the current page number changes
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  // Controls the PageView (lets the button swipe to the next page)
  final PageController controller = PageController();

  // Which slide is showing now (0, 1, 2)
  int currentPage = 0;

  // The 3 slides: image, title, description
  final List<Map<String, String>> pages = [
    {
      'image': 'assets/images/doctor.png',
      'title': 'Never Miss a Dose',
      'text': 'Get reminders and mark your medicines as taken, missed or snoozed.',
    },
    {
      'image': 'assets/images/booking.png',
      'title': 'Manage Appointments',
      'text': 'Find doctors, book appointments and keep your health records in one place.',
    },
    {
      'image': 'assets/images/chatbot.png',
      'title': 'Ask the AI Assistant',
      'text': 'Get simple explanations of medical terms and general health questions.',
    },
  ];

  // Replace onboarding with the login screen (Back won't return here)
  void goToLogin() {
    Navigator.pushReplacementNamed(context, '/login');
  }

  // Free the controller when the screen is closed
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isLast = currentPage == pages.length - 1;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Skip button, top right, goes straight to login
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: goToLogin,
                child: const Text('Skip'),
              ),
            ),

            // Swipeable slides
            Expanded(
              child: PageView.builder(
                controller: controller,
                itemCount: pages.length,
                // Runs every time the user swipes to a new page
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final page = pages[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      // Centers image + text together in the middle of the screen
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Fixed height, so the text sits right below it
                        Image.asset(
                          page['image']!,
                          height: 280,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 32),
                        Text(
                          page['title']!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          page['text']!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            // Dots: the current page is wider and blue
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(pages.length, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: currentPage == index ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: currentPage == index
                        ? const Color(0xFF5B8DEF)
                        : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),

            const SizedBox(height: 24),

            // Next / Get Started button (reusable widget)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: MyButton(
                text: isLast ? 'Get Started' : 'Next',
                onPressed: () {
                  if (isLast) {
                    goToLogin();
                  } else {
                    // Slide to the next page
                    controller.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}