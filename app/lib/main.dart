import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'data/mock_data.dart';
import 'screens/login_screen.dart';
import 'screens/player_screen.dart';
import 'screens/subject_detail_screen.dart';
import 'screens/subscription_screen.dart';
import 'state/demo_state.dart';
import 'theme/app_theme.dart';
import 'widgets/app_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  DemoState.instance.load();
  runApp(const DemoApp());
}

class DemoApp extends StatelessWidget {
  const DemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: DemoState.instance,
      builder: (BuildContext context, Widget? _) {
        return MaterialApp(
          title: 'منصة المحاضرات',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode:
              DemoState.instance.isDark ? ThemeMode.dark : ThemeMode.light,
          locale: const Locale('ar'),
          supportedLocales: const <Locale>[Locale('ar'), Locale('en')],
          localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          builder: (BuildContext context, Widget? child) => Directionality(
            textDirection: TextDirection.rtl,
            child: ColoredBox(
              color: Theme.of(context).scaffoldBackgroundColor,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: child ?? const SizedBox.shrink(),
                ),
              ),
            ),
          ),
          initialRoute: '/login',
          onGenerateRoute: appRoute,
        );
      },
    );
  }
}

/// Hash routes so every screen can be opened straight from a URL:
/// /#/login, /#/home, /#/subjects, /#/subjects/physics, /#/player/phy-1,
/// /#/progress, /#/subscription, /#/account
///
/// Two optional query params make the demo states reachable by link:
/// ?state=empty|error|loading and ?theme=light|dark
Route<dynamic> appRoute(RouteSettings settings) {
  final String raw = settings.name ?? '/login';
  final int q = raw.indexOf('?');
  final String path = q >= 0 ? raw.substring(0, q) : raw;
  final Map<String, String> params =
      Uri.splitQueryString(q >= 0 ? raw.substring(q + 1) : '');
  final List<String> parts =
      path.split('/').where((String p) => p.isNotEmpty).toList();

  final String? stateParam = params['state'];
  if (stateParam != null) {
    final ViewStatus forced = switch (stateParam) {
      'empty' => ViewStatus.empty,
      'error' => ViewStatus.error,
      'loading' => ViewStatus.loading,
      _ => ViewStatus.ready,
    };
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => DemoState.instance.load(forced: forced),
    );
  }
  final String? themeParam = params['theme'];
  if (themeParam != null) {
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => DemoState.instance.setTheme(themeParam != 'light'),
    );
  }

  Widget page;
  switch (parts.isEmpty ? 'login' : parts.first) {
    case 'home':
      page = const AppShell(initialIndex: 0);
    case 'subjects':
      page = parts.length > 1
          ? SubjectDetailScreen(subjectId: parts[1])
          : const AppShell(initialIndex: 1);
    case 'progress':
      page = const AppShell(initialIndex: 2);
    case 'account':
      page = const AppShell(initialIndex: 3);
    case 'player':
      page = PlayerScreen(
        lessonId: parts.length > 1
            ? parts[1]
            : MockData.subjects.first.lessons.first.id,
      );
    case 'subscription':
      page = const SubscriptionScreen();
    default:
      page = const LoginScreen();
  }

  return PageRouteBuilder<dynamic>(
    settings: settings,
    transitionDuration: const Duration(milliseconds: 220),
    pageBuilder: (_, __, ___) => page,
    transitionsBuilder: (_, Animation<double> animation, __, Widget child) =>
        FadeTransition(opacity: animation, child: child),
  );
}
