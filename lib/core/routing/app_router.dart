import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:travelgo/core/providers/auth_provider.dart';
import 'package:travelgo/features/auth/role_selection_screen.dart';
import 'package:travelgo/features/admin/add_destination_screen.dart';
import 'package:travelgo/features/admin/edit_destination_screen.dart';
import 'package:travelgo/data/models/destination.dart';
import 'package:travelgo/features/home/home_screen.dart';
import 'package:travelgo/features/explore/explore_screen.dart';
import 'package:travelgo/features/explore/destination_detail_screen.dart';
import 'package:travelgo/features/explore/recommendation_screen.dart';
import 'package:travelgo/features/trip_planner/my_trip_screen.dart';
import 'package:travelgo/features/trip_planner/trip_detail_screen.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  final role = ref.watch(authProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    redirect: (context, state) {
      final isLoggedIn = role != null;
      final isLoggingIn = state.uri.path == '/login';

      if (!isLoggedIn && !isLoggingIn) return '/login';
      if (isLoggedIn && isLoggingIn) return '/';
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const RoleSelectionScreen(),
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) {
          return AppScaffold(child: child);
        },
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/explore',
            builder: (context, state) {
              final category = state.uri.queryParameters['category'];
              return ExploreScreen(initialCategory: category ?? 'All');
            },
            routes: [
              GoRoute(
                path: 'detail/:id',
                builder: (context, state) {
                  final id = state.pathParameters['id']!;
                  return DestinationDetailScreen(destinationId: id);
                },
              ),
            ],
          ),
          GoRoute(
            path: '/admin/add-destination',
            builder: (context, state) => const AddDestinationScreen(),
          ),
          GoRoute(
            path: '/admin/edit-destination',
            builder: (context, state) {
              final destination = state.extra as Destination;
              return EditDestinationScreen(destination: destination);
            },
          ),
          GoRoute(
            path: '/recommendation',
            builder: (context, state) => const RecommendationScreen(),
          ),
          GoRoute(
            path: '/my-trip',
            builder: (context, state) => const MyTripScreen(),
            routes: [
              GoRoute(
                path: 'detail/:id',
                builder: (context, state) {
                  final id = state.pathParameters['id']!;
                  return TripDetailScreen(tripId: id);
                },
              ),
            ],
          ),
        ],
      ),
    ],
  );
});

/// A shared scaffold containing the navigation rail/drawer
class AppScaffold extends StatelessWidget {
  final Widget child;

  const AppScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    // For web, use a side navigation rail for larger screens
    // For smaller screens, standard bottom navigation bar
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 800) {
          // Web / Tablet Layout
          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  selectedIndex: _calculateSelectedIndex(context),
                  onDestinationSelected: (int index) => _onItemTapped(index, context),
                  labelType: NavigationRailLabelType.all,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home),
                      label: Text('Home'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.explore_outlined),
                      selectedIcon: Icon(Icons.explore),
                      label: Text('Explore'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.luggage_outlined),
                      selectedIcon: Icon(Icons.luggage),
                      label: Text('My Trip'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.auto_awesome_outlined),
                      selectedIcon: Icon(Icons.auto_awesome),
                      label: Text('AI Recommend'),
                    ),
                  ],
                ),
                const VerticalDivider(thickness: 1, width: 1),
                Expanded(child: child),
              ],
            ),
          );
        } else {
          // Mobile Layout
          return Scaffold(
            body: child,
            bottomNavigationBar: NavigationBar(
              selectedIndex: _calculateSelectedIndex(context),
              onDestinationSelected: (int index) => _onItemTapped(index, context),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.explore_outlined),
                  selectedIcon: Icon(Icons.explore),
                  label: 'Explore',
                ),
                NavigationDestination(
                  icon: Icon(Icons.luggage_outlined),
                  selectedIcon: Icon(Icons.luggage),
                  label: 'My Trip',
                ),
                NavigationDestination(
                  icon: Icon(Icons.auto_awesome_outlined),
                  selectedIcon: Icon(Icons.auto_awesome),
                  label: 'AI Recommend',
                ),
              ],
            ),
          );
        }
      },
    );
  }

  static int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.path;
    if (location == '/') return 0;
    if (location.startsWith('/explore')) return 1;
    if (location.startsWith('/my-trip')) return 2;
    if (location.startsWith('/recommendation')) return 3;
    return 0;
  }

  static void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/');
        break;
      case 1:
        context.go('/explore');
        break;
      case 2:
        context.go('/my-trip');
        break;
      case 3:
        context.go('/recommendation');
        break;
    }
  }
}
