// lib/core/routes/app_router.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../layouts/admin_layout.dart';
import '../layouts/user_layout.dart';

import '../../features/auth/providers/auth_provider.dart';
import '../../features/auth/screens/login_screen.dart';

import '../../features/dashboard/screens/admin_dashboard_screen.dart';
import '../../features/dashboard/screens/user_dashboard_screen.dart';

import '../../features/transaction/screens/admin_transaction_screen.dart';
import '../../features/transaction/screens/user_income_screen.dart';
import '../../features/transaction/screens/user_expense_screen.dart';

import '../../features/report/screens/admin_report_screen.dart';
import '../../features/report/screens/user_report_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final auth = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final location = state.matchedLocation;
      final isLoginPage = location == '/login';

      if (!auth.isLoggedIn) {
        return isLoginPage ? null : '/login';
      }

      if (auth.user!.isAdmin) {
        if (isLoginPage) return '/admin/dashboard';

        final isAdminRoute = location.startsWith('/admin');

        if (!isAdminRoute) {
          return '/admin/dashboard';
        }
      }

      if (auth.user!.isUser) {
        if (isLoginPage) return '/user/dashboard';

        final isUserRoute = location.startsWith('/user');

        if (!isUserRoute) {
          return '/user/dashboard';
        }
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),

      ShellRoute(
        builder: (context, state, child) {
          return AdminLayout(child: child);
        },
         routes: [
          GoRoute(
            path: '/admin/dashboard',
            builder: (context, state) => const AdminDashboardScreen(),
          ),
          GoRoute(
            path: '/admin/transactions',
            builder: (context, state) => const AdminTransactionScreen(),
          ),
          GoRoute(
            path: '/admin/report',
            builder: (context, state) => const AdminReportScreen(),
          ),
        ],
      ),

      ShellRoute(
        builder: (context, state, child) {
          return UserLayout(child: child);
        },
        routes: [
          GoRoute(
            path: '/user/dashboard',
            builder: (context, state) => const UserDashboardScreen(),
          ),
          GoRoute(
            path: '/user/income',
            builder: (context, state) => const UserIncomeScreen(),
          ),
          GoRoute(
            path: '/user/expense',
            builder: (context, state) => const UserExpenseScreen(),
          ),
          GoRoute(
            path: '/user/report',
            builder: (context, state) => const UserReportScreen(),
          ),
        ],
      ),
    ],
  );
});