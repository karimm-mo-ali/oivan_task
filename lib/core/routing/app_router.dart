import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/sof_user_reputation/logic/cubit/sof_user_reputation_cubit.dart';
import '../../features/sof_user_reputation/ui/sof_user_reputation_screen.dart';
import '../../features/sof_users/logic/cubit/sof_users_cubit.dart';
import '../../features/sof_users/ui/sof_users_screen.dart';
import '../di/dependency_injection.dart';
import 'routes.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    final arguments = settings.arguments;

    switch (settings.name) {
      case Routes.usersScreen:
        return MaterialPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => SofUsersCubit(getIt())..initialize(),
                child: const SofUsersScreen(),
              ),
        );

      case Routes.userReputationScreen:
        if (arguments is Map<String, dynamic>) {
          final int? userId = (arguments['userId'] as num?)?.toInt();
          if (userId == null || userId <= 0) {
            return _errorRoute();
          }
          return MaterialPageRoute(
            builder:
                (_) => BlocProvider(
                  create:
                      (context) =>
                          SofUserReputationCubit(getIt())
                            ..getSofUserReputation(userId: userId),
                  child: SofUserReputationScreen(userId: userId),
                ),
          );
        }
        return _errorRoute();

      default:
        return null;
    }
  }

  Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder:
          (_) => const Scaffold(
            body: Center(child: Text('Error: Route not found!')),
          ),
    );
  }
}
