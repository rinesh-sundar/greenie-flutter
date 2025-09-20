import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:greenie/app/routes/app_router.dart';
import 'package:greenie/app/theme/app_theme.dart';
import 'package:greenie/data/repositories/auth_repository.dart';
import 'package:greenie/logic/bloc/auth/auth_bloc.dart';
import 'package:greenie/presentation/screens/shared/role_selection_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(
          create: (context) => AuthRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => AuthBloc(
              authRepository: RepositoryProvider.of<AuthRepository>(context),
            ),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Trash Tracker',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          onGenerateRoute: AppRouter.onGenerateRoute,
          home: const RoleSelectionScreen(),
        ),
      ),
    );
  }
}