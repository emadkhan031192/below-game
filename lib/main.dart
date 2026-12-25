import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// BELOW — Flutter shell around the single-file HTML game in
/// `assets/game.html`.
///
/// - Landscape, immersive fullscreen (system bars hidden, swipe to reveal).
/// - Screen stays on while playing (FLAG_KEEP_SCREEN_ON in MainActivity).
/// - Android back button: first press sends Escape to the game (pause /
///   back to menu); a second press within ~2.5 s asks before exiting.
/// - Game progress lives in the WebView's localStorage, on-device only.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations(const [
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(const BelowApp());
}

class BelowApp extends StatelessWidget {
  const BelowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BELOW',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFC0392B), // the boy's red scarf
          surface: Color(0xFF0A1018),
        ),
      ),
      home: const GamePage(),
    );
  }
}

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> with WidgetsBindingObserver {
  late final WebViewController _controller;
  bool _loaded = false;
  DateTime? _lastBackPress;

  static const String _escapeJs = '''
(function () {
  var opts = { key: 'Escape', code: 'Escape', keyCode: 27, which: 27,
               bubbles: true, cancelable: true };
  document.dispatchEvent(new KeyboardEvent('keydown', opts));
  window.dispatchEvent(new KeyboardEvent('keydown', opts));
  document.dispatchEvent(new KeyboardEvent('keyup', opts));
  window.dispatchEvent(new KeyboardEvent('keyup', opts));
})();
''';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.black)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) {
            if (mounted && !_loaded) setState(() => _loaded = true);
          },
          onNavigationRequest: (request) {
            final url = request.url;
            // The game is a bundled local file. Allow local/blob/data
            // navigations, but never let the WebView wander off to the
            // web (multiplayer is peer-to-peer and needs no navigation).
            if (url.startsWith('file:') ||
                url.startsWith('about:') ||
                url.startsWith('data:') ||
                url.startsWith('blob:')) {
              return NavigationDecision.navigate;
            }
            return NavigationDecision.prevent;
          },
          onWebResourceError: (_) {
            // A failed sub-resource must not strand the player on the
            // loading screen.
            if (mounted && !_loaded) setState(() => _loaded = true);
          },
        ),
      )
      ..loadFlutterAsset('assets/game.html');
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Pause the game when the app goes to the background.
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      unawaited(_sendEscape());
    }
    if (state == AppLifecycleState.resumed) {
      unawaited(
        SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky),
      );
    }
  }

  Future<void> _sendEscape() async {
    try {
      await _controller.runJavaScript(_escapeJs);
    } catch (_) {
      // Page not ready yet — nothing to pause.
    }
  }

  Future<void> _onBackPressed() async {
    final now = DateTime.now();
    final last = _lastBackPress;
    _lastBackPress = now;
    if (last == null || now.difference(last) > const Duration(milliseconds: 2500)) {
      // First press: pause / open the game's own menu.
      await _sendEscape();
      return;
    }
    // Second quick press: confirm exit so progress is never lost by accident.
    _lastBackPress = null;
    if (!mounted) return;
    final exit = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF0A1018),
        title: const Text('Leave BELOW?'),
        content: const Text('Your progress is saved on this device.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Stay'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Exit'),
          ),
        ],
      ),
    );
    if (exit == true) {
      await SystemNavigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) unawaited(_onBackPressed());
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          fit: StackFit.expand,
          children: [
            WebViewWidget(controller: _controller),
            if (!_loaded)
              const ColoredBox(
                color: Colors.black,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'BELOW',
                        style: TextStyle(
                          color: Color(0xFFD7DEE8),
                          fontSize: 34,
                          letterSpacing: 14,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        width: 46,
                        child: Divider(color: Color(0xFFC0392B), thickness: 2),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
