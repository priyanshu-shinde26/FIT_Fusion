import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import 'core/constants/app_theme.dart';
import 'package:flutter/foundation.dart';
import 'firebase_options.dart';
import 'core/router/app_router.dart';
import 'core/network/mock_http_client.dart';
import 'features/auth/data/auth_repository_impl.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/domain/usecases/signup_usecase.dart';
import 'features/auth/domain/usecases/logout_usecase.dart';
import 'features/auth/presentation/providers/auth_provider.dart';
import 'features/events/data/event_repository_impl.dart';
import 'features/events/domain/usecases/get_events_usecase.dart';
import 'features/events/presentation/providers/event_provider.dart';
import 'features/fitness/data/fitness_repository_impl.dart';
import 'features/fitness/domain/usecases/get_fitness_stats_usecase.dart';
import 'features/fitness/domain/usecases/get_motivational_quote_usecase.dart';
import 'features/fitness/presentation/providers/fitness_provider.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'features/profile/data/repositories/profile_repository_impl.dart';
import 'features/profile/domain/usecases/get_profile_usecase.dart';
import 'features/profile/domain/usecases/save_profile_usecase.dart';
import 'features/profile/domain/usecases/upload_profile_picture_usecase.dart';
import 'features/profile/presentation/providers/profile_provider.dart';
import 'features/wearable/data/repositories/wearable_repository_impl.dart';
import 'features/wearable/domain/usecases/connect_device_usecase.dart';
import 'features/wearable/domain/usecases/scan_devices_usecase.dart';
import 'features/wearable/presentation/providers/wearable_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    if (kIsWeb) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    } else {
      await Firebase.initializeApp(); // Uses google-services.json for Android
    }
  } catch (e) {
    debugPrint('Firebase Initialization Warning: $e');
  }

  await Hive.initFlutter();

  final prefs = await SharedPreferences.getInstance();

  // Auth Depedencies
  final authRepo = AuthRepositoryImpl(prefs: prefs);

  // Event Dependencies
  final mockHttpClient = MockHttpClient();
  final eventRepo = EventRepositoryImpl(mockHttpClient);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(
            repository: authRepo,
            loginUseCase: LoginUseCase(authRepo),
            signupUseCase: SignupUseCase(authRepo),
            logoutUseCase: LogoutUseCase(authRepo),
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => EventProvider(
            getEventsUseCase: GetEventsUseCase(eventRepo),
          ),
        ),
        ChangeNotifierProvider(
          create: (_) {
            final repo = FitnessRepositoryImpl();
            return FitnessProvider(
              getFitnessStatsUseCase: GetFitnessStatsUseCase(repo),
              getMotivationalQuoteUseCase: GetMotivationalQuoteUseCase(repo),
            );
          },
        ),
        ChangeNotifierProvider(
          create: (_) {
            final repo = ProfileRepositoryImpl(
              database: FirebaseDatabase.instance,
              storage: FirebaseStorage.instance,
            );
            return ProfileProvider(
              getProfileUseCase: GetProfileUseCase(repo),
              saveProfileUseCase: SaveProfileUseCase(repo),
              uploadProfilePictureUseCase: UploadProfilePictureUseCase(repo),
            );
          },
        ),
        ChangeNotifierProvider(
          create: (_) {
            final repo = WearableRepositoryImpl();
            return WearableProvider(
              wearableRepository: repo,
              scanDevicesUseCase: ScanDevicesUseCase(repo),
              connectDeviceUseCase: ConnectDeviceUseCase(repo),
            );
          },
        ),
      ],
      child: MyApp(prefs: prefs),
    ),
  );
}

class MyApp extends StatelessWidget {
  final SharedPreferences prefs;
  const MyApp({super.key, required this.prefs});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'FitEvent',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
    );
  }
}


