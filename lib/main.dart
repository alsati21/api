import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc_user/bloc_add_user/cubit_new_user.dart';
import 'bloc_user/bloc_delete_user/cubit_delete_user.dart';
import 'bloc_user/bloc_detiles_user/cubit_user_detiles.dart';
import 'bloc_user/bloc_get_all_users/cubit_get_all_users.dart';
import 'home_screen.dart';
import 'injection.dart';

void main() {
  initGitiIt();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => getIt<CubitUser>()),
          BlocProvider(create: (context) => getIt<CubitNewUser>()),
          BlocProvider(create: (context) => getIt<CubitDeleteUser>()),
          BlocProvider(create: (context) => getIt<CubitUserDetiles>()),
        ],
        child: const HomeScreen(),
      ),
    );
  }
}
