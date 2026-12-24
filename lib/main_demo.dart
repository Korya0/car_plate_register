// Demo-only entry point. Real production entry stays in lib/main.dart.
import 'package:car_register/app.dart';
import 'package:car_register/core/di/app_providers.dart';
import 'package:car_register/core/router/app_router.dart';
import 'package:car_register/demo/demo_data_sources.dart';
import 'package:car_register/demo/preview_bridge.dart';
import 'package:car_register/features/access_control/di/access_control_providers.dart';
import 'package:car_register/features/access_control/presentation/providers/access_control_notifier.dart';
import 'package:car_register/features/home/di/brochures_providers.dart';
import 'package:car_register/features/home/presentation/providers/home_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final bridge = PreviewBridge.instance;
  final demoBrochures = DemoBrochureRemoteDataSource();

  runApp(
    ProviderScope(
      overrides: [
        accessControlRemoteDataSourceProvider.overrideWithValue(
          const DemoAccessControlRemoteDataSource(),
        ),
        brochureRemoteDataSourceProvider.overrideWithValue(demoBrochures),
        localAuthProvider.overrideWithValue(const DemoLocalAuthService()),
        homeNotifierProvider.overrideWith(DemoHomeNotifier.new),
      ],
      child: const DemoShell(
        arabicKeyboard: true,
        child: _DemoController(child: CarRegisterApp()),
      ),
    ),
  );

  bridge.start();
}

// Demo-only notifier that lets the preview shell force real screen states.
final class DemoHomeNotifier extends HomeNotifier {
  void demoSet(HomeState next) => state = next;
}

class _DemoController extends StatefulWidget {
  const _DemoController({required this.child});

  final Widget child;

  @override
  State<_DemoController> createState() => _DemoControllerState();
}

class _DemoControllerState extends State<_DemoController> {
  String get _currentPath {
    try {
      return AppRouter.router.routerDelegate.currentConfiguration.uri.path;
    } catch (_) {
      return '/access-code';
    }
  }

  @override
  void initState() {
    super.initState();
    final container = ProviderScope.containerOf(context);
    final bridge = PreviewBridge.instance;

    void ensureSession() {
      if (container.read(accessCodeProvider).isEmpty) {
        container.read(accessCodeProvider.notifier).save('DEMO');
      }
    }

    bridge.onGo = (route) {
      if (route != '/access-code') ensureSession();
      AppRouter.router.go(route);
    };
    bridge.onQuickLogin = () {
      ensureSession();
      AppRouter.router.go('/home');
    };

    bridge.screenState.addListener(_reloadForForcedState);
    AppRouter.router.routerDelegate.addListener(_reportScreen);
    WidgetsBinding.instance.addPostFrameCallback((_) => _reportScreen());
  }

  void _reloadForForcedState() {
    final container = ProviderScope.containerOf(context);
    final forced = PreviewBridge.instance.screenState.value;
    final notifier = container.read(homeNotifierProvider.notifier)
        as DemoHomeNotifier;
    final code = container.read(accessCodeProvider);

    if (_currentPath == '/access-code') {
      container.read(accessCodeNotifierProvider.notifier).reset();
      return;
    }
    if (code.isEmpty) return;

    switch (forced) {
      case 'loading':
        notifier.demoSet(const HomeState(isLoading: true));
      case 'empty':
        notifier.demoSet(const HomeState());
        notifier.loadBrochures(accessCode: code);
      case 'error':
      case 'offline':
        notifier.demoSet(const HomeState());
        notifier.loadBrochures(accessCode: code);
      default:
        notifier.loadBrochures(accessCode: code);
    }
  }

  void _reportScreen() => PreviewBridge.instance.screen(_currentPath);

  @override
  void dispose() {
    PreviewBridge.instance.screenState.removeListener(_reloadForForcedState);
    AppRouter.router.routerDelegate.removeListener(_reportScreen);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
