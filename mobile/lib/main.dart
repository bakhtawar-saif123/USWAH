import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/welcome_screen.dart';
import 'screens/onboarding_01_screen.dart';
import 'screens/onboarding_02_screen.dart';
import 'screens/onboarding_03_screen.dart';

import 'features/authentication/signup_screen.dart';
import 'features/authentication/login_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/assessment_intro_screen.dart';
import 'screens/assessment_question_screen.dart';
import 'screens/assessment_support_screen.dart';
import 'screens/assessment_deepening_screen.dart';
import 'screens/assessment_root_cause_screen.dart';
import 'screens/assessment_results_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/journey_overview_screen.dart';
import 'screens/trait_details_screen.dart';
import 'screens/learn_quran_screen.dart';
import 'screens/learn_hadith_screen.dart';
import 'screens/learn_seerah_screen.dart';
import 'screens/journey_reflection_screen.dart';
import 'screens/challenge_overview_screen.dart';
import 'screens/daily_challenge_screen.dart';
import 'screens/challenge_checkin_screen.dart';
import 'screens/final_assessment_screen.dart';
import 'screens/journey_complete_screen.dart';
import 'screens/seerah_home_screen.dart';
import 'screens/seerah_category_screen.dart';
import 'screens/seerah_story_screen.dart';
import 'screens/scenarios_home_screen.dart';
import 'screens/scenario_detail_screen.dart';
import 'screens/scenario_response_screen.dart';
import 'screens/scenario_outcome_screen.dart';
import 'screens/journal_home_screen.dart';
import 'screens/journal_new_entry_screen.dart';
import 'screens/journal_entry_detail_screen.dart';
import 'screens/analytics_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/account_details_screen.dart';
import 'screens/priority_list_screen.dart';

void main() => runApp(const UswahApp());

class UswahApp extends StatelessWidget {
  const UswahApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Uswah',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8F3EA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF124C43),
          primary: const Color(0xFF124C43),
          secondary: const Color(0xFFC9A66B),
          surface: const Color(0xFFF8F3EA),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const SplashScreen(),
        '/welcome': (_) => const WelcomeScreen(),
        '/onboarding-01': (_) => const Onboarding01Screen(),
        '/onboarding-02': (_) => const Onboarding02Screen(),
        '/onboarding-03': (_) => const Onboarding03Screen(),
        '/signup': (_) => const SignupScreen(),
        '/login': (_) => const LoginScreen(),
        '/forgot-password': (_) => const ForgotPasswordScreen(),
        '/assessment-intro': (_) => const AssessmentIntroScreen(),
        '/assessment-screening': (_) => const AssessmentQuestionScreen(),
        '/assessment-support': (_) => const AssessmentSupportScreen(),
        '/assessment-deepening': (_) => const AssessmentDeepeningScreen(),
        '/assessment-root-cause': (_) => const AssessmentRootCauseScreen(),
        '/assessment-results': (_) => const AssessmentResultsScreen(),
        '/dashboard': (_) => const DashboardScreen(),
        '/journey': (_) => const JourneyOverviewScreen(),
        '/trait-details': (_) => const TraitDetailsScreen(),
        '/learn-quran': (_) => const LearnQuranScreen(),
        '/learn-hadith': (_) => const LearnHadithScreen(),
        '/learn-seerah': (_) => const LearnSeerahScreen(),
        '/journey-reflection': (_) => const JourneyReflectionScreen(),
        '/challenge-overview': (_) => const ChallengeOverviewScreen(),
        '/daily-challenge': (_) => const DailyChallengeScreen(),
        '/challenge-checkin': (_) => const ChallengeCheckinScreen(),
        '/final-assessment': (_) => const FinalAssessmentScreen(),
        '/journey-complete': (_) => const JourneyCompleteScreen(),
        '/seerah': (_) => const SeerahHomeScreen(),
        '/seerah-category': (_) => const SeerahCategoryScreen(),
        '/seerah-story': (_) => const SeerahStoryScreen(),
        '/scenarios': (_) => const ScenariosHomeScreen(),
        '/scenario-detail': (_) => const ScenarioDetailScreen(),
        '/scenario-response': (_) => const ScenarioResponseScreen(),
        '/scenario-outcome': (_) => const ScenarioOutcomeScreen(),
        '/journal': (_) => const JournalHomeScreen(),
        '/journal-new': (_) => const JournalNewEntryScreen(),
        '/journal-detail': (_) => const JournalEntryDetailScreen(),
        '/analytics': (_) => const AnalyticsScreen(),
        '/settings': (_) => const SettingsScreen(),
        '/account-details': (_) => const AccountDetailsScreen(),
        '/priority-list': (_) => const PriorityListScreen(),
      },
    );
  }
}
