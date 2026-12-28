import 'package:material_ui/material_ui.dart';
import '../widgets/my_button_widget.dart';
import '../widgets/my_textformfield_widget.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String? nameError;
  String? emailError;
  String? phoneError;
  String? passwordError;

  // Check the fields, then go to login
  void signUp() {
    setState(() {
      nameError = nameController.text.isEmpty ? 'Enter your name' : null;
      emailError = emailController.text.isEmpty ? 'Enter your email' : null;
      phoneError = phoneController.text.isEmpty ? 'Enter your phone' : null;
      passwordError = passwordController.text.length < 6
          ? 'At least 6 characters'
          : null;
    });

    if (nameError == null &&
        emailError == null &&
        phoneError == null &&
        passwordError == null) {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Image.asset('assets/images/logo.png', width: 80),
              const SizedBox(height: 16),
              const Text(
                'Create Account',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const Text('Signup to medmate'),
              const SizedBox(height: 32),
              MyTextFormField(
                controller: nameController,
                labelText: 'Full Name',
                hintText: 'Salifa Shrestha',
                icon: Icons.person_outline,
                errorText: nameError,
              ),
              const SizedBox(height: 16),
              MyTextFormField(
                controller: emailController,
                labelText: 'Email',
                hintText: 'you@example.com',
                icon: Icons.email_outlined,
                errorText: emailError,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              MyTextFormField(
                controller: phoneController,
                labelText: 'Phone',
                hintText: '+977 98XXXXXXXX',
                icon: Icons.phone_outlined,
                errorText: phoneError,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 16),
              MyTextFormField(
                controller: passwordController,
                labelText: 'Password',
                hintText: 'At least 6 characters',
                icon: Icons.lock_outline,
                errorText: passwordError,
                isObscure: true,
              ),
              const SizedBox(height: 24),
              MyButton(text: 'Sign Up', onPressed: signUp),
              TextButton(
                onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
                child: const Text('Already have an account? Sign In'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}