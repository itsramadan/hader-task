import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hader/helper/styles.dart';
import 'package:hader/utility/un_focus.dart';

import 'app_config/providers.dart';
import 'navigation/custom_navigation.dart';
import 'navigation/routes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations(
      [
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ],
    );
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );
    return MultiBlocProvider(
      providers: ProviderList.providers,
      child: MaterialApp(
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
          child: UnFocus(child: child ?? Container()),
        ),
        initialRoute: Routes.BOOKING,
        navigatorKey: CustomNavigator.navigatorState,
        onGenerateRoute: CustomNavigator.onCreateRoute,
        navigatorObservers: [
          CustomNavigator.routeObserver,
        ],
        debugShowCheckedModeBanner: false,
        scaffoldMessengerKey: CustomNavigator.scaffoldState,
        title: "Hader",
        theme: ThemeData(
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            scrolledUnderElevation: 0,
            surfaceTintColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.dark,
              statusBarBrightness: Brightness.light,
            ),
          ),
          pageTransitionsTheme: const PageTransitionsTheme(
            builders: {
              TargetPlatform.android: CupertinoPageTransitionsBuilder(),
              TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
            },
          ),
          snackBarTheme: SnackBarThemeData(contentTextStyle: TextStyle(fontFamily: "Inter-Medium")),
          primaryColor: Styles.PRIMARY_COLOR,
          colorScheme: ColorScheme.light(
            primary: Styles.PRIMARY_COLOR,
          ),
          checkboxTheme: CheckboxThemeData(
            overlayColor: WidgetStateProperty.all<Color>(
              Styles.PRIMARY_COLOR.withValues(alpha: 0.1),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5.0),
            ),
          ),
          fontFamily: 'Inter-Medium',
          scaffoldBackgroundColor: Styles.SCAFFOLD_COLOR,
        ),
      ),
    );
  }
}