import 'package:agrilandbridge/pages/auth/role_selection_page.dart';
import 'package:agrilandbridge/pages/features/add_land_page.dart';
import 'package:agrilandbridge/pages/land/land_list_page.dart';
// import 'package:agrilandbridge/pages/features/interactive_map_page.dart';
import 'package:flutter/material.dart';
import 'pages/land/my_lands_page.dart';
import 'pages/land/location_picker_page.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';

import 'app_localizations.dart';
import 'pages/auth/welcome_page.dart';
import 'pages/auth/login_page.dart';
import 'pages/auth/register_page.dart';
import 'pages/auth/seller_form_page.dart';
import 'pages/home/home_page.dart';
import 'pages/features/interactive_map_page.dart';
import 'pages/features/price_estimator_page.dart';
import 'pages/features/land_properties_page.dart';
import 'pages/features/land_verification_page.dart';
import 'pages/features/land_visualization_page.dart';
import 'pages/features/tehsil_office_search_page.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale _locale = const Locale('en');
  ThemeMode _themeMode = ThemeMode.light;
  bool _isLoggedIn = false;
  String? _userEmail;

  void setLocale(Locale locale) {
    setState(() => _locale = locale);
  }

  void setThemeMode(ThemeMode mode) {
    setState(() => _themeMode = mode);
  }

  void setLoginStatus(bool status, {String? email}) {
    setState(() {
      _isLoggedIn = status;
      _userEmail = email;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: _locale,
      supportedLocales: const [
        Locale('en', 'US'),
        Locale('hi', 'IN'),
        Locale('mr', 'IN')
      ],
      // localizationsDelegates: const [
      //   GlobalMaterialLocalizations.delegate,
      //   GlobalWidgetsLocalizations.delegate,
      //   GlobalCupertinoLocalizations.delegate,
      // ],
      debugShowCheckedModeBanner: false,
      title: 'Agri Land Bridge',
      theme: ThemeData.light().copyWith(
        primaryColor: const Color(0xFF2C3E50),
        scaffoldBackgroundColor: const Color.fromARGB(255, 219, 228, 237),
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.blueGrey,
        ).copyWith(
          secondary: const Color.fromARGB(255, 169, 234, 219),
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          bodyMedium: TextStyle(color: Colors.black87),
        ),
      ),
      darkTheme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.dark(
          primary: Colors.blueGrey[800]!,
          secondary: const Color.fromARGB(255, 69, 134, 119),
        ),
      ),
      themeMode: _themeMode,
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomePage(),
        '/login': (context) => LoginPage(
          onLogin: (email) {
            final state = context.findAncestorStateOfType<_MyAppState>();
            state?.setLoginStatus(true, email: email);
          },
        ),

        '/register': (context) => const RegisterPage(),
        '/sellerForm': (context) => const SellerFormPage(),
        '/role': (context) => RoleSelectionPage(),
        '/home': (context) => HomePage(
          setLocale: setLocale,
          setThemeMode: setThemeMode,
          isLoggedIn: _isLoggedIn,
          userEmail: _userEmail,
          onLogout: () => setLoginStatus(false),
        ),
        '/interactiveMap': (context) => const InteractiveMapPage(),
        '/priceEstimator': (context) => const PriceEstimatorPage(),
        '/landProperties': (context) => const LandPropertiesPage(),
        '/landVerification': (context) => const LandVerificationPage(),
        '/landVisualization': (context) => const LandVisualizationPage(),
        '/findTehsilOffice': (context) => const TehsilOfficeSearchPage(),
        '/addLand': (context) => const AddLandPage(),
        '/myLands': (context) => const MyLandsPage(),
        '/locationPicker': (context) => const LocationPickerPage(),
        // '/landProperties': (context) => LandListPage(),
      },
    );
  }
}