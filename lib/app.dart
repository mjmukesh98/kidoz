import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/constants/app_strings.dart';
import 'core/routes/app_router.dart';
import 'core/theme/app_theme.dart';
import 'data/services/audio_service.dart';

class JungleJuniorsApp extends StatefulWidget {
  const JungleJuniorsApp({super.key});

  @override
  State<JungleJuniorsApp> createState() => _JungleJuniorsAppState();
}

class _JungleJuniorsAppState extends State<JungleJuniorsApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!mounted) return;
    final audio = context.read<JungleAudioService>();
    switch (state) {
      case AppLifecycleState.resumed:
        audio.onAppForeground();
        break;
      case AppLifecycleState.inactive:
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
        audio.onAppBackground();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppStrings.appFullTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.jungleTheme,
      routerConfig: appRouter,
    );
  }
}
