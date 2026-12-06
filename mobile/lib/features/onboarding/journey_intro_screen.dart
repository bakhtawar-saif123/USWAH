
import 'package:flutter/material.dart';
import '../assessment/assessment_intro_screen.dart';

class JourneyIntroScreen extends StatelessWidget {
  const JourneyIntroScreen({super.key});

  static const Color emerald = Color(0xFF174F46);
  static const Color ivory = Color(0xFFF8F6EF);
  static const Color sage = Color(0xFFE8EFE7);
  static const Color gold = Color(0xFFD6AD70);
  static const Color dark = Color(0xFF263B34);
  static const Color muted = Color(0xFF78847D);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ivory,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(23, 18, 23, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Header
              // Header with in-app back button
                Row(
                children: [
                    IconButton(
                    onPressed: () {
                        Navigator.pop(context);
                    },
                    icon: const Icon(
                        Icons.arrow_back_rounded,
                        color: emerald,
                    ),
                    ),
                    const SizedBox(width: 5),
                    Container(
                    height: 43,
                    width: 43,
                    decoration: const BoxDecoration(
                        color: sage,
                        shape: BoxShape.circle,
                    ),
                    child: const Icon(
                        Icons.spa_rounded,
                        color: emerald,
                        size: 25,
                    ),
                    ),
                    const SizedBox(width: 11),
                    const Text(
                    'USWAH',
                    style: TextStyle(
                        color: emerald,
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 4,
                    ),
                    ),
                ],
                ),

              const SizedBox(height: 35),

              // Welcome heading
              const Text(
                'A beautiful journey \n starts within.',
                style: TextStyle(
                  color: emerald,
                  fontSize: 32,
                  height: 1.2,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 13),

              const Text(
                'Discover the beauty of Islamic character '
                'and take meaningful steps towards becoming '
                'a better version of yourself.',
                style: TextStyle(
                  color: muted,
                  fontSize: 15,
                  height: 1.7,
                ),
              ),

              const SizedBox(height: 28),

              // Quran ayah card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: emerald,
                  borderRadius: BorderRadius.circular(23),
                  border: Border.all(
                    color: gold.withValues(alpha: 0.65),
                    width: 1,
                  ),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.auto_awesome,
                      color: gold,
                      size: 23,
                    ),

                    const SizedBox(height: 17),

                    const Text(
                      'لَقَدْ كَانَ لَكُمْ فِي رَسُولِ اللَّهِ أُسْوَةٌ حَسَنَةٌ',
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        color: Color(0xFFFFF7E9),
                        fontSize: 23,
                        height: 2,
                      ),
                    ),

                    const SizedBox(height: 17),

                    const Text(
                      '“Indeed, in the Messenger of Allah '
                      'you have an excellent example.”',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFFF6ECDD),
                        fontSize: 16,
                        height: 1.7,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 17),

                    Container(
                      height: 1,
                      width: 55,
                      color: gold,
                    ),

                    const SizedBox(height: 13),

                    const Text(
                      'SURAH AL-AHZAB · 33:21',
                      style: TextStyle(
                        color: gold,
                        fontSize: 11,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              const Text(
                'Learn from the best examples',
                style: TextStyle(
                  color: dark,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Real guidance. Real examples. Meaningful change.',
                style: TextStyle(
                  color: muted,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 19),

              // Learning pillars
              _pillarCard(
                icon: Icons.menu_book_rounded,
                title: 'The Qur’an',
                subtitle:
                    'Discover divine guidance for patience, '
                    'kindness, honesty and inner strength.',
                number: '01',
              ),

              const SizedBox(height: 13),

              _pillarCard(
                icon: Icons.mosque_rounded,
                title: 'The Seerah of Prophet Muhammad ﷺ',
                subtitle:
                    'Learn how the Prophet ﷺ demonstrated '
                    'mercy, patience, forgiveness and wisdom '
                    'in real situations.',
                number: '02',
              ),

              const SizedBox(height: 13),

              _pillarCard(
                icon: Icons.people_alt_rounded,
                title: 'The Companions (رضي الله عنهم)',
                subtitle:
                    'Explore inspiring examples of faith, '
                    'courage, generosity and beautiful character.',
                number: '03',
              ),

              const SizedBox(height: 27),

              // Second ayah
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: sage,
                  borderRadius: BorderRadius.circular(19),
                ),
                child: const Column(
                  children: [
                    Text(
                      'وَإِنَّكَ لَعَلَىٰ خُلُقٍ عَظِيمٍ',
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: emerald,
                        fontSize: 24,
                        height: 1.8,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      '“And indeed, you are of a great '
                      'moral character.”',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: dark,
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'SURAH AL-QALAM · 68:4',
                      style: TextStyle(
                        color: emerald,
                        fontSize: 10,
                        letterSpacing: 1.3,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Continue button
              SizedBox(
                width: double.infinity,
                height: 57,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                        builder: (context) => const AssessmentIntroScreen(),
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
                        'Begin My Journey',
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

              const SizedBox(height: 17),

              const Center(
                child: Text(
                  'Small steps. Sincere intentions. Lasting growth.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: muted,
                    fontSize: 11,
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

  static Widget _pillarCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String number,
  }) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: const Color(0xFFE8E9E1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 49,
            width: 49,
            decoration: BoxDecoration(
              color: sage,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon, color: emerald, size: 25),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  number,
                  style: const TextStyle(
                    color: gold,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: const TextStyle(
                    color: emerald,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 12,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
