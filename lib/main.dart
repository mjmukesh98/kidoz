import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'data/repositories/profile_repository.dart';
import 'data/repositories/progress_repository.dart';
import 'data/repositories/settings_repository.dart';
import 'data/services/audio_service.dart';
import 'data/services/local_storage_service.dart';
import 'features/profiles/view_model/profiles_view_model.dart';
import 'features/rewards/view_model/progress_view_model.dart';
import 'features/settings/view_model/settings_view_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  final JungleStorage storage = LocalStorageService();
  await storage.init();

  runApp(
    MultiProvider(
      providers: [
        Provider<JungleStorage>.value(value: storage),
        Provider<JungleAudioService>(
          create: (_) => JungleAudioService(),
          dispose: (_, service) => service.dispose(),
        ),
        Provider<ProfileRepository>(
          create: (_) => ProfileRepository(storage),
        ),
        Provider<ProgressRepository>(
          create: (_) => ProgressRepository(storage),
        ),
        Provider<SettingsRepository>(
          create: (_) => SettingsRepository(storage),
        ),
        ChangeNotifierProvider<SettingsViewModel>(
          create: (ctx) => SettingsViewModel(
            ctx.read<SettingsRepository>(),
            ctx.read<JungleAudioService>(),
          ),
        ),

        ChangeNotifierProvider<ProfilesViewModel>(
          create: (ctx) => ProfilesViewModel(
            ctx.read<ProfileRepository>(),
          ),
        ),
        ChangeNotifierProvider<ProgressViewModel>(
          create: (ctx) => ProgressViewModel(
            ctx.read<ProgressRepository>(),
            ctx.read<ProfilesViewModel>().profile.id,
          ),
        ),
      ],
      child: const JungleJuniorsApp(),
    ),
  );
}
