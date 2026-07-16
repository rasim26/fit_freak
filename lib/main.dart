import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fit_freak/firebase_options.dart';
import 'package:fit_freak/profile_setup_screen.dart';
import 'package:fit_freak/profile_setup_viewmodel.dart';
import 'package:fit_freak/services/user_profile_service.dart';
import 'package:fit_freak/services/workout_plan_service.dart';
import 'package:fit_freak/services/plan_generator_service.dart';
import 'package:fit_freak/excercise/excercise_service.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  // Initialize Firebase and enable Firestore offline persistence
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    FirebaseFirestore.instance.settings = const Settings(
      persistenceEnabled: true,
      cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
    );
  } catch (e) {
    debugPrint(
      'Firebase initialization failed: $e. Using local in-memory fallback.',
    );
  }

  // Load exercise catalog reference data
  await ExerciseCatalogService.instance.load();

  // Keep splash screen visible for at least 3 seconds to show it beautifully
  await Future.delayed(const Duration(seconds: 3));

  FlutterNativeSplash.remove();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<UserProfileService>(create: (_) => UserProfileService()),
        Provider<WorkoutPlanService>(
          create: (_) {
            FirebaseFirestore? firestore;
            try {
              if (Firebase.apps.isNotEmpty) {
                firestore = FirebaseFirestore.instance;
              }
            } catch (e) {
              debugPrint('Firestore initialization failed: $e');
            }
            return WorkoutPlanService(firestore);
          },
        ),
        Provider<PlanGeneratorService>(create: (_) => PlanGeneratorService()),
        ChangeNotifierProvider<ProfileSetupViewModel>(
          create: (context) => ProfileSetupViewModel(
            profileService: context.read<UserProfileService>(),
            planService: context.read<WorkoutPlanService>(),
            planGenerator: context.read<PlanGeneratorService>(),
            uid: 'guest_user_123',
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Fit Freak',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.cyan,
            brightness: Brightness.dark,
          ),
        ),
        home: const ProfileSetupScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
