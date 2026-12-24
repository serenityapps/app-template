import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:serenity_core/serenity_core.dart';
import 'package:serenity_ui/serenity_ui.dart';

void main() {
  // TODO(app): back this with shared_preferences once app-core v0.2 ships it.
  final controller = SupportPromptController(MemoryKeyValueStore());
  runApp(TemplateApp(controller: controller));
}

/// Root of the app. Rename `TemplateApp` and the title on first use.
class TemplateApp extends StatefulWidget {
  const TemplateApp({super.key, required this.controller});

  final SupportPromptController controller;

  @override
  State<TemplateApp> createState() => _TemplateAppState();
}

class _TemplateAppState extends State<TemplateApp> {
  late final UsageTracker _tracker = UsageTracker(widget.controller);
  Timer? _timer;
  bool _showNotice = false;

  @override
  void initState() {
    super.initState();
    _tracker.start();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) => _check());
  }

  Future<void> _check() async {
    await _tracker.checkpoint();
    if (!mounted || _showNotice || !widget.controller.shouldShow) return;
    await widget.controller.markShown();
    setState(() => _showNotice = true);
  }

  Future<void> _onChoice(SupportChoice choice) async {
    await widget.controller.recordChoice(choice);
    // TODO(app): start the supporter purchase or open StoreLinks here.
    setState(() => _showNotice = false);
  }

  @override
  void dispose() {
    _timer?.cancel();
    unawaited(_tracker.stop());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SerenityApp(
      title: 'App template',
      home: Stack(
        children: [
          const SerenityScaffold(
            title: 'App template',
            body: Center(child: Text('Replace this screen with the app.')),
          ),
          if (_showNotice)
            Positioned.fill(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(SerenitySpacing.m),
                  child: SingleChildScrollView(
                    child: SupportNotice(
                      strings: SupportNoticeStrings.english,
                      onChoice: _onChoice,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
