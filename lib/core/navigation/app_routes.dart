import 'package:dev_task/features/repositories/presentation/cubit/repo_cubit.dart';
import 'package:dev_task/features/repositories/presentation/screens/repository_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRoutes {
  static const String repository = "/";
  static GoRouter routes = GoRouter(
    initialLocation: repository,
    routes: [
      GoRoute(
        path: repository,
        builder: (context, state) => BlocProvider(
          create: (context) => RepoCubit()..getrepos(),
          child: RepositoryScreen(),
        ),
      ),
    ],
  );
}
