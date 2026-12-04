
import 'package:flutter/material.dart';

class AssessmentIntroScreen extends StatelessWidget {
  const AssessmentIntroScreen({super.key});

  static const Color emerald = Color(0xFF174F46);
  static const Color ivory = Color(0xFFF8F6EF);
  static const Color sage = Color(0xFFE8EFE7);
  static const Color gold = Color(0xFFD6AD70);
  static const Color dark = Color(0xFF263B34);
  static const Color muted = Color(0xFF78847D);

  Widget traitCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color iconColor,
  }) {
    return Expanded(
      child: Container(
        height: 150,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFE8E9E1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                color: sage,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(icon, color: iconColor, size: 23),
            ),
            const Spacer(),
            Text(
              title,
              style: const TextStyle(
                color: emerald,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              subtitle,
              style: const TextStyle(
                color: muted,
                fontSize: 11,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ivory,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(23, 15, 23, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Header
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: emerald,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    'USWAH',
                    style: TextStyle(
                      color: emerald,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 4,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: sage,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'GET TO KNOW YOURSELF',
                      style: TextStyle(
                        color: emerald,
                        fontSize: 9,
                        letterSpacing: 0.7,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Decorative icon
              Center(
                child: Container(
                  height: 92,
                  width: 92,
                  decoration: BoxDecoration(
                    color: sage,
                    shape: BoxShape.circle,
                    border: Border.all(color: gold, width: 1.3),
                  ),
                  child: const Icon(
                    Icons.self_improvement_rounded,
                    color: emerald,
                    size: 47,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Center(
                child: Text(
                  'YOUR JOURNEY BEGINS WITH YOU',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: gold,
                    fontSize: 10,
                    letterSpacing: 1.8,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Understand yourself.\\nGrow with purpose.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: emerald,
                  fontSize: 30,
                  height: 1.25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 13),

              const Text(
                'Every meaningful change begins with self-awareness. '
                'Take a moment to reflect on your emotions, habits '
                'and everyday responses.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: muted,
                  fontSize: 14,
                  height: 1.7,
                ),
              ),

              const SizedBox(height: 28),

              // Quran reflection card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: emerald,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.auto_awesome,
                      color: gold,
                      size: 22,
                    ),
                    SizedBox(height: 13),
                    Text(
                      'قَدْ أَفْلَحَ مَن زَكَّاهَا',
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFFFFF7E9),
                        fontSize: 27,
                        height: 1.8,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      '“Successful indeed is the one who purifies it.”',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFFF6ECDD),
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'SURAH ASH-SHAM  ·  91:9',
                      style: TextStyle(
                        color: gold,
                        fontSize: 10,
                        letterSpacing: 1.4,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'Four areas of growth',
                style: TextStyle(
                  color: dark,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Explore the areas that shape your everyday life.',
                style: TextStyle(
                  color: muted,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 17),

              // Trait cards - row one
              Row(
                children: [
                  traitCard(
                    icon: Icons.local_fire_department_rounded,
                    title: 'Anger',
                    subtitle: 'Understand your reactions and triggers.',
                    iconColor: const Color(0xFFB87555),
                  ),
                  const SizedBox(width: 13),
                  traitCard(
                    icon: Icons.spa_rounded,
                    title: 'Patience',
                    subtitle: 'Develop calmness and self-control.',
                    iconColor: emerald,
                  ),
                ],
              ),

              const SizedBox(height: 13),

              // Trait cards - row two
              Row(
                children: [
                  traitCard(
                    icon: Icons.waves_rounded,
                    title: 'Stress',
                    subtitle: 'Understand pressure and daily challenges.',
                    iconColor: const Color(0xFF648A9B),
                  ),
                  const SizedBox(width: 13),
                  traitCard(
                    icon: Icons.favorite_border_rounded,
                    title: 'Anxiety',
                    subtitle: 'Explore worry and emotional uncertainty.',
                    iconColor: const Color(0xFF8B789E),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // Privacy and reassurance note
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: sage,
                  borderRadius: BorderRadius.circular(17),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.favorite_rounded,
                      color: emerald,
                      size: 21,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'There are no perfect answers. Be honest '
                        'with yourself. This assessment is a tool '
                        'for self-reflection and personal growth, '
                        'not a medical diagnosis.',
                        style: TextStyle(
                          color: dark,
                          fontSize: 12,
                          height: 1.6,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Start button
              SizedBox(
                width: double.infinity,
                height: 57,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Assessment questions are coming next.',
                        ),
                        backgroundColor: emerald,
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
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Start My Assessment',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(Icons.arrow_forward_rounded),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 15),

              const Center(
                child: Text(
                  'Take your time. Every step matters.',
                  style: TextStyle(
                    color: muted,
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
