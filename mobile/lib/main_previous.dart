
import 'package:flutter/material.dart';
import 'features/authentication/login_screen.dart';

void main() {
  runApp(const UswahApp());
}

class UswahApp extends StatelessWidget {
  const UswahApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Uswah',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8F6EF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF174F46),
          primary: const Color(0xFF174F46),
          secondary: const Color(0xFFD6AD70),
          surface: const Color(0xFFF8F6EF),
        ),
        fontFamily: 'Roboto',
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  static const Color emerald = Color(0xFF174F46);
  static const Color ivory = Color(0xFFF8F6EF);
  static const Color sage = Color(0xFFE7F0E8);
  static const Color gold = Color(0xFFD6AD70);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 28,
              vertical: 24,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 25),

                // App Logo
                Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    color: sage,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: gold,
                      width: 1.5,
                    ),
                  ),
                  child: const Icon(
                    Icons.spa_rounded,
                    color: emerald,
                    size: 52,
                  ),
                ),

                const SizedBox(height: 22),

                // App Name
                const Text(
                  'USWAH',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 5,
                    color: emerald,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'A journey towards a better you',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Color(0xFF68766F),
                    letterSpacing: 0.3,
                  ),
                ),

                const SizedBox(height: 55),

                // Welcome Message
                const Text(
                  'Grow with Purpose.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 29,
                    fontWeight: FontWeight.w700,
                    color: emerald,
                  ),
                ),

                const SizedBox(height: 16),

                const Text(
                  'Discover yourself, strengthen your character, '
                  'and take small meaningful steps towards becoming '
                  'the best version of yourself.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.7,
                    color: Color(0xFF596760),
                  ),
                ),

                const SizedBox(height: 38),

                // Get Started Button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: emerald,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Get Started',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                const Text(
                  'Small steps. Meaningful growth.',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF89938C),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Temporary next screen for testing navigation
class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F6EF),
        title: const Text('Get Started'),
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Your journey with Uswah begins here.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Color(0xFF174F46),
            ),
          ),
        ),
      ),
    );
  }
}
