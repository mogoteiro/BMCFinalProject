import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb, kDebugMode;
import 'firebase_options.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:ecommerce_app/screens/auth_wrapper.dart';
import 'package:ecommerce_app/providers/cart_provider.dart'; 
import 'package:provider/provider.dart'; 


void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  // During development it's convenient to skip the native splash so you
  // can see debug UI and logs immediately. Preserve the native splash only
  // in non-debug (release/profile) modes.
  if (!kDebugMode) {
    FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  }

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // For web, ensure auth persistence is set to LOCAL so sessions survive
  // full page reloads / app restarts.
  if (kIsWeb) {
    try {
      await FirebaseAuth.instance.setPersistence(Persistence.LOCAL);
    } catch (e) {
      // Ignore if not supported on the current platform; helpful for logs.
      // In debug, this will show more detail in the console.
      // ignore: avoid_print
      print('Could not set web auth persistence: $e');
    }
  }
  
  runApp(
    // 2. We wrap our app in the provider
    ChangeNotifierProvider(
      // 3. This "creates" one instance of our cart
      create: (context) => CartProvider(),
      // 4. The child is our normal app
      child: const MyApp(),
    ),
  );

  // Remove the native splash only when not in debug mode. In debug we
  // don't preserve so there's nothing to remove; this avoids the app
  // appearing stuck behind the splash during development.
  if (!kDebugMode) {
    FlutterNativeSplash.remove();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'eCommerce App',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const AuthWrapper(),
    );
  }
}
