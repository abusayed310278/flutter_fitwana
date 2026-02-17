import 'package:firebase_core/firebase_core.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/firebase_options.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
// 1. ADD THIS IMPORT
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

import 'package:fitwnata_app/services/storage_service.dart';
import 'package:fitwnata_app/services/notification_service.dart';

import 'localization/app_translations.dart';
import 'splash_screen.dart';
import 'core/constants/payment_constants.dart';

Future<void> main() async {
  // Ensure that Flutter bindings are initialized before calling native code.
  WidgetsFlutterBinding.ensureInitialized();
  await _initializeFirebase();

  // 2. INITIALIZE DATE FORMATTING FOR YOUR SUPPORTED LOCALES
  // This loads the calendar & date rules for each language.
  await initializeDateFormatting('en_US', null);
  await initializeDateFormatting('ar_SA', null);
  await initializeDateFormatting('fr_FR', null);

  // Initialize Stripe with your sandbox keys
  try {
    Stripe.publishableKey = PaymentConstants.stripePublishableKey;
    await Stripe.instance.applySettings();
    print('Stripe initialized successfully');
  } catch (e) {
    print('Error initializing Stripe: $e');
    // Continue with app even if Stripe fails to initialize
  }

  try {
    // Initialize our StorageService
    await StorageService.init();
  } catch (e) {
    print('Error initializing StorageService: $e');
  }
  
  try {
    // Initialize notification service
    await NotificationService.instance.initialize();
  } catch (e) {
    print('Error initializing NotificationService: $e');
  }
  //
  // try {
  //   await Get.putAsync(() => CartService().init());
  // } catch (e) {
  //   print('Error initializing CartService: $e');
  // }

  // Fetch the saved locale before the app runs to prevent language flicker
  Locale? locale;
  try {
    locale = await _getSavedLocale();
  } catch (e) {
    print('Error getting saved locale: $e');
    // Fallback to default locale
    locale = const Locale('en', 'US');
  }

  runApp(MyApp(savedLocale: locale));
}

Future<void> _initializeFirebase() async {
  // macOS is not configured in firebase_options.dart; skip init to avoid crash.
  if (kIsWeb ||
      defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    return;
  }

  debugPrint(
    'Firebase not configured for ${defaultTargetPlatform.name}. '
    'Run FlutterFire CLI to add desktop config.',
  );
}

/// Helper function to read the saved locale from your StorageService.
/// This ensures the app starts with the correct language.
Future<Locale> _getSavedLocale() async {
  try {
    // Use the correct methods from the StorageService instance
    final languageCode = StorageService.instance.getLanguageCode() ?? 'en';
    final countryCode = StorageService.instance.getCountryCode() ?? 'US';

    return Locale(languageCode, countryCode);
  } catch (e) {
    print('Error in _getSavedLocale: $e');
    rethrow;
  }
}


class MyApp extends StatelessWidget {
  final Locale savedLocale;
  const MyApp({Key? key, required this.savedLocale}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Fitwnata',
      initialRoute: AppRoutes.splash,
      getPages: appPages,

      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: Colors.white,
      ),
      debugShowCheckedModeBanner: false,

      // --- GetX Localization Setup ---
      translations: AppTranslations(),      // Your translations class
      locale: savedLocale,                  // The initial locale loaded from storage
      fallbackLocale: const Locale('en', 'US'), // Locale to use if the initial one fails


    );
  }
}
