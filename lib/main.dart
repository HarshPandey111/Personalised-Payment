import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/loan.dart';
import 'features/loans/presentation/loan_list_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(LoanAdapter());
  await Hive.openBox<Loan>('loans');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Loan Tracker',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.dark(
          primary: Colors.amber.shade400,
          secondary: Colors.tealAccent.shade200,
          background: const Color(0xFF121212),
          surface: const Color(0xFF1E1E2C),
          onPrimary: Colors.black,
          onSecondary: Colors.black,
          onBackground: Colors.white70,
          onSurface: Colors.white70,
          error: Colors.redAccent.shade200,
        ),
        scaffoldBackgroundColor: const Color(0xFF121212),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E1E2C),
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.amber),
          titleTextStyle: TextStyle(
            color: Colors.amber,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        cardTheme: const CardThemeData(  // <-- Change here
          color: Color(0xFF1E1E2C),
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Colors.amber.shade400,
          foregroundColor: Colors.black,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white70, fontSize: 16),
          titleMedium: TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.w600),
          headlineSmall: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold),
        ),
      ),
      home: const LoanListScreen(),
    );
  }
}
