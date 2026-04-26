import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:notes_application/firebase_options.dart';
import 'package:notes_application/providers/db_provider.dart';
import 'package:notes_application/providers/my_auth_provider.dart';
import 'package:notes_application/utils/route_helper.dart';
import 'package:provider/provider.dart';

final scaffoldMessengerkey = GlobalKey<ScaffoldMessengerState>();
final navigatorkey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => MyAuthProvider(),
          lazy: false,
        ),
        ChangeNotifierProvider(create: (context) => DbProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: RouteHelper.route(),
        onGenerateRoute: (settings) => RouteHelper.onGeneratesRoutes(settings),
        theme: ThemeData(
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1F86DA),
              foregroundColor: Colors.white,
              elevation: 5,
              minimumSize: const Size(300, 45),
              textStyle: const TextStyle(fontSize: 16),
            ),
          ),
          inputDecorationTheme: InputDecorationThemeData(
            filled: true,
            fillColor: Colors.green.shade100,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
            ),
          ),
        ),
        scaffoldMessengerKey: scaffoldMessengerkey,
        navigatorKey: navigatorkey,
      ),
    );
  }
}
