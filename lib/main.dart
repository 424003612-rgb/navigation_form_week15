import 'package:flutter/material.dart';

// Main brand color from the Figma design (dark brown/black)
const Color kDark = Color(0xFF1A0505);

void main() {
  runApp(const MyApp());
}

// ---------------------------------------------------------------
// Argument class: carries the login data to /confirmation
// ---------------------------------------------------------------
class LoginArgs {
  final String email;
  final String password;

  const LoginArgs({required this.email, required this.password});
}

// ---------------------------------------------------------------
// App root: MaterialApp with named routes
// ---------------------------------------------------------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PinoySarsa Login',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: kDark),
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      initialRoute: '/', // the first screen shown
      routes: {
        '/': (context) => const LoginScreen(),
        '/confirmation': (context) => const ConfirmationScreen(),
      },
    );
  }
}

// ---------------------------------------------------------------
// Shared helpers so both screens match the Figma style
// ---------------------------------------------------------------

// Dark circle with an icon inside (the logo)
class _LogoCircle extends StatelessWidget {
  const _LogoCircle({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      height: 110,
      decoration: const BoxDecoration(color: kDark, shape: BoxShape.circle),
      child: Icon(icon, color: Colors.white, size: 52),
    );
  }
}

// Dark, rounded, full-width button style (Log In / Back)
ButtonStyle _darkButtonStyle() {
  return ElevatedButton.styleFrom(
    backgroundColor: kDark,
    foregroundColor: Colors.white,
    minimumSize: const Size.fromHeight(46),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  );
}

// Rounded text box with a dark border (red when there is an error)
InputDecoration _inputDecoration(String hint) {
  OutlineInputBorder border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: color),
    );
  }

  return InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF6B6B6B)),
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    isDense: true,
    enabledBorder: border(kDark),
    focusedBorder: border(kDark),
    errorBorder: border(Colors.red),
    focusedErrorBorder: border(Colors.red),
  );
}

// ---------------------------------------------------------------
// Screen 1: Login (route "/")
// StatefulWidget because it owns the controllers and the form key
// ---------------------------------------------------------------
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // The key that lets us call validate() on the whole Form
  final _formKey = GlobalKey<FormState>();

  // Controllers hold what the user typed
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    // Free the controllers when the screen is removed
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // A validator returns an error message (String) if invalid, or null if valid
  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';

    if (email.isEmpty) {
      return 'Please enter your email.';
    }

    // Simple classroom check: one @, no spaces, and a domain with a dot
    final atIndex = email.indexOf('@');
    final hasSingleAt = atIndex > 0 && atIndex == email.lastIndexOf('@');
    final domain = hasSingleAt ? email.substring(atIndex + 1) : '';
    final hasValidDomain = domain.contains('.') &&
        !domain.startsWith('.') &&
        !domain.endsWith('.');

    if (email.contains(' ') || !hasSingleAt || !hasValidDomain) {
      return 'Enter a valid email like name@example.com.';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    final password = value ?? '';

    if (password.isEmpty) {
      return 'Please enter your password.';
    }
    if (password.length < 6) {
      return 'Password must be at least 6 characters.';
    }
    return null;
  }

  void _showMessage(String message, Color color) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: color,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  void _login() {
    // validate() runs every validator; it is true only if all return null
    if (_formKey.currentState!.validate()) {
      _showMessage('Login successful!', Colors.green);
      Navigator.pushNamed(
        context,
        '/confirmation',
        arguments: LoginArgs(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        ),
      );
    } else {
      // Invalid: stay on this screen, show the flash message and field errors
      _showMessage('Invalid login. Please check your email and password.',
          Colors.red);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        foregroundColor: kDark,
        centerTitle: true,
        title: const Text('PinoySarsa'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 16),
                const Center(child: _LogoCircle(icon: Icons.restaurant)),
                const SizedBox(height: 14),
                const Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'PINOYSARSA\n',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: 'Famous Filipino\nCuisine'),
                    ],
                  ),
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13),
                ),
                const SizedBox(height: 32),
                const Text(
                  'Login',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _emailController,
                  decoration: _inputDecoration('Enter Email'),
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  validator: _validateEmail,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _passwordController,
                  decoration: _inputDecoration('Enter Password'),
                  obscureText: true,
                  validator: _validatePassword,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _login,
                  style: _darkButtonStyle(),
                  child: const Text('Log In'),
                ),
                const SizedBox(height: 12),
                const Center(
                  child: Text(
                    'Forgot Password?',
                    style: TextStyle(
                      fontSize: 12,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
                const SizedBox(height: 72),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account? ",
                        style: TextStyle(fontSize: 12)),
                    Text(
                      'Sign Up',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------
// Screen 2: Confirmation (route "/confirmation")
// ---------------------------------------------------------------
class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Read the arguments that were passed by pushNamed()
    final args = ModalRoute.of(context)?.settings.arguments;

    // Safety check: happens if this page is reloaded without any data
    if (args is! LoginArgs) {
      return Scaffold(
        appBar: AppBar(title: const Text('Confirmation')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('No login data found.'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Back'),
              ),
            ],
          ),
        ),
      );
    }

    // Show the password as dots instead of the real text
    final maskedPassword = '•' * args.password.length;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        foregroundColor: kDark,
        centerTitle: true,
        title: const Text('Confirmation'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              const Center(child: _LogoCircle(icon: Icons.check)),
              const SizedBox(height: 20),
              const Text(
                'Login Successful',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              Text('Email: ${args.email}'),
              const SizedBox(height: 8),
              Text('Password: $maskedPassword'),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () => Navigator.pop(context), // back to Login
                style: _darkButtonStyle(),
                child: const Text('Back'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}