
import 'package:chat_app/core/service/di.dart';
import 'package:chat_app/core/service/providers.dart';
import 'package:chat_app/core/service/theme_data.dart';
import 'package:chat_app/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/service/shared_prefrences.dart';
import 'features/auth/presention/pages/login_page.dart';
import 'features/home/presention/pages/home_page.dart';
import 'features/settings/presention/manager/theme_cubit/theme_cubit.dart';

void main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  setupServiceLocator();
  await SharedPrefs.init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: Providers.providers,
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return BlocBuilder<ThemeCubit, ThemeState>(
            builder: (context, state) {
              return MaterialApp(
                themeMode: SharedPrefs.getData(key: "theme") == "dark"
                    ? ThemeMode.dark
                    : ThemeMode.light,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                debugShowCheckedModeBanner: false,
                home: child,
              );
            },
          );
        },
        // child: const HomePage(),
        child: SharedPrefs.getData(key: "uid") != null ? const HomePage() : const LoginPage(),
      ),
    );
  }
}
