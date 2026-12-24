import 'package:material_ui/material_ui.dart';

import '../core/theme/app_theme.dart';
import 'router.dart';

class PraiseApp extends StatefulWidget {
  const PraiseApp({super.key});

  @override
  State<PraiseApp> createState() => _PraiseAppState();
}

class _PraiseAppState extends State<PraiseApp> {
  final _router = createRouter();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: '칭찬해',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: _router,
    );
  }
}
