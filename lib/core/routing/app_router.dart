import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:afrocode_events/core/routing/route_names.dart';
import 'package:afrocode_events/core/widgets/scaffold_with_nav_bar.dart';
import 'package:afrocode_events/features/auth/presentation/auth_screen.dart';
import 'package:afrocode_events/features/home/presentation/home_screen.dart';
import 'package:afrocode_events/features/events/presentation/search_screen.dart';
import 'package:afrocode_events/features/events/presentation/event_detail_screen.dart';
import 'package:afrocode_events/features/organizer/presentation/create_event_screen.dart';
import 'package:afrocode_events/features/tickets/presentation/my_tickets_screen.dart';
import 'package:afrocode_events/features/profile/presentation/profile_screen.dart';
import 'package:afrocode_events/features/help/presentation/help_center_screen.dart';
import 'package:afrocode_events/features/notifications/presentation/notifications_screen.dart';
import 'package:afrocode_events/features/auth/presentation/splash_screen.dart';
import 'package:afrocode_events/features/auth/presentation/onboarding_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        name: RouteNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        name: RouteNames.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/auth',
        name: RouteNames.auth,
        builder: (context, state) => const AuthScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithNavBar(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                name: RouteNames.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/search',
                name: RouteNames.search,
                builder: (context, state) => const SearchScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/create-event',
                name: RouteNames.createEvent,
                builder: (context, state) => const CreateEventScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/my-tickets',
                name: RouteNames.myTickets,
                builder: (context, state) => const MyTicketsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                name: RouteNames.profile,
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/events/:eventId',
        name: RouteNames.eventDetail,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final eventId = state.pathParameters['eventId']!;
          return EventDetailScreen(eventId: eventId);
        },
      ),
      GoRoute(
        path: '/help',
        name: RouteNames.helpCenter,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const HelpCenterScreen(),
      ),
      GoRoute(
        path: '/notifications',
        name: RouteNames.notifications,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const NotificationsScreen(),
      ),
    ],
  );
});
