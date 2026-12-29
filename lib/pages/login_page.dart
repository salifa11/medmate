import 'package:material_ui/material_ui.dart';

import '../widgets/my_button_widget.dart';
import '../widgets/my_textformfield_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String? emailError;
  String? passwordError;

  // Check the fields, then go to the dashboard
  void signIn() {
    final email = emailController.text.trim();
    final password = passwordController.text;

    setState(() {
      if (email.isEmpty) {
        emailError = 'Enter your email';
      } else if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
        emailError = 'Enter a valid email';
      } else {
        emailError = null;
      }

      if (password.isEmpty) {
        passwordError = 'Enter your password';
      } else if (password.length < 6) {
        passwordError = 'At least 6 characters';
      } else {
        passwordError = null;
      }
    });

    if (emailError == null && passwordError == null) {
      Navigator.pushReplacementNamed(context, '/dashboard');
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
                'Welcome back',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const Text('Sign in to continue to medmate'),
              const SizedBox(height: 32),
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
                controller: passwordController,
                labelText: 'Password',
                hintText: 'Enter your password',
                icon: Icons.lock_outline,
                errorText: passwordError,
                isObscure: true,
              ),
              const SizedBox(height: 24),
              MyButton(text: 'Sign in', onPressed: signIn),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, '/signup'),
                child: const Text('New here? Sign Up'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
