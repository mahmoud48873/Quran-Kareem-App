import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/quran_repository.dart';
import 'presentation/screens/splash_screen.dart';

final ValueNotifier<bool> quranDarkMode = ValueNotifier<bool>(false);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  quranDarkMode.value = prefs.getBool('dark_mode') ?? false;
  runApp(const QuranApp());
}

class QuranApp extends StatelessWidget {
  const QuranApp({super.key});
  @override
  Widget build(BuildContext context) => RepositoryProvider<QuranRepository>(
    create: (_) => QuranRepository(),
    child: ValueListenableBuilder<bool>(
      valueListenable: quranDarkMode,
      builder: (_, dark, __) => MaterialApp(
        title: 'القرآن الكريم', debugShowCheckedModeBanner: false,
        theme: AppTheme.theme, darkTheme: AppTheme.darkTheme,
        themeMode: dark ? ThemeMode.dark : ThemeMode.light,
        locale: const Locale('ar'), supportedLocales: const [Locale('ar')],
        localizationsDelegates: const [GlobalMaterialLocalizations.delegate, GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
        home: const SplashScreen(),
      ),
    ),
  );
}
