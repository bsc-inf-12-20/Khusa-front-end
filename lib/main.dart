import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/account_statements_screen.dart';
import 'screens/atm_branch_locator_screen.dart';
import 'screens/bills_subscriptions_screen.dart';
import 'screens/budget_screen.dart';
import 'screens/card_management_screen.dart';
import 'screens/dashboard_home_screen.dart';
import 'screens/documents_kyc_screen.dart';
import 'screens/financial_analytics_screen.dart';
import 'screens/fraud_alert_security_screen.dart';
import 'screens/help_support_screen.dart';
import 'screens/investment_screen.dart';
import 'screens/lending_screen.dart';
import 'screens/link_card_screen.dart';
import 'screens/loans_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/password_change_screen.dart';
import 'screens/payments_screen.dart';
import 'screens/personal_screen.dart';
import 'screens/referral_invite_screen.dart';
import 'screens/request_money_screen.dart';
import 'screens/rewards_cashback_screen.dart';
import 'screens/send_money_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/transaction_details_screen.dart';
import 'screens/user_profile_screen.dart';

void main() {
  runApp(const FinanceApp());
}

class FinanceApp extends StatelessWidget {
  const FinanceApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Finance Pro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF2563EB),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB)),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2563EB),
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2563EB),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),
      home: const LoginScreen(),
      routes: {
        '/login': (_) => const LoginScreen(),
        '/signup': (_) => const SignupScreen(),
        '/forgot': (_) => const ForgotPasswordScreen(),
        '/onboarding': (_) => const OnboardingScreen(),
        '/dashboard': (_) => const DashboardScreen(),
        '/dashboard_home': (_) => const DashboardHomeScreen(),
        '/account_statements': (_) => const AccountStatementsScreen(),
        '/atm_branch_locator': (_) => const AtmBranchLocatorScreen(),
        '/bills_subscriptions': (_) => const BillsSubscriptionsScreen(),
        '/budget': (_) => const BudgetScreen(),
        '/card_management': (_) => const CardManagementScreen(),
        '/documents_kyc': (_) => const DocumentsKycScreen(),
        '/financial_analytics': (_) => const FinancialAnalyticsScreen(),
        '/fraud_alert_security': (_) => const FraudAlertSecurityScreen(),
        '/help_support': (_) => const HelpSupportScreen(),
        '/investment': (_) => const InvestmentScreen(),
        '/lending': (_) => const LendingScreen(),
        '/link_card': (_) => const LinkCardScreen(),
        '/loans': (_) => const LoansScreen(),
        '/notifications': (_) => const NotificationsScreen(),
        '/password_change': (_) => const PasswordChangeScreen(),
        '/payments': (_) => const PaymentsScreen(),
        '/personal': (_) => const PersonalScreen(),
        '/referral_invite': (_) => const ReferralInviteScreen(),
        '/request_money': (_) => const RequestMoneyScreen(),
        '/rewards_cashback': (_) => const RewardsCashbackScreen(),
        '/send_money': (_) => const SendMoneyScreen(),
        '/settings': (_) => const SettingsScreen(),
        '/transaction_details': (_) => const TransactionDetailsScreen(),
        '/user_profile': (_) => const UserProfileScreen(),
      },
    );
  }
}
