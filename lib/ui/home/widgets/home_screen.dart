import 'package:app_template/l10n/app_localizations.dart';
import 'package:app_template/ui/home/view_models/home_view_model.dart';
import 'package:flutter/widgets.dart';
import 'package:serenity_core/serenity_core.dart';
import 'package:serenity_ui/serenity_ui.dart';

/// The sample screen: a counter with one primary action (D12), the Settings
/// gear, and [supportSlot] in the layout flow below the counter (PLATFORM
/// §7.5 c). Replace with the app's first screen.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.viewModel,
    required this.onOpenSettings,
    this.supportSlot = const SizedBox.shrink(),
  });

  final HomeViewModel viewModel;
  final VoidCallback onOpenSettings;

  /// Core's `SupportPromptSlot`, wired to [HomeViewModel.idle].
  final Widget supportSlot;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Listener(
      // Any tap counts as activity for the idle moment.
      onPointerDown: (_) => viewModel.touched(),
      child: SerenityScaffold(
        title: l.appTitle,
        actions: [SettingsButton(onPressed: onOpenSettings)],
        body: ListenableBuilder(
          listenable: Listenable.merge([
            viewModel,
            viewModel.add,
            viewModel.reset,
          ]),
          builder: (context, _) => ListView(
            padding: const EdgeInsets.all(SerenitySpacing.m),
            children: [
              Semantics(
                liveRegion: true,
                child: Text(
                  l.homeCount(viewModel.count),
                  textAlign: TextAlign.center,
                  style: SerenityTheme.of(context).typography.title,
                ),
              ),
              const SizedBox(height: SerenitySpacing.l),
              SerenityButton(
                label: l.homeAdd,
                onPressed: viewModel.add.running ? null : viewModel.add.execute,
              ),
              const SizedBox(height: SerenitySpacing.s),
              SerenityButton(
                label: l.homeReset,
                variant: SerenityButtonVariant.secondary,
                onPressed: viewModel.count == 0 || viewModel.reset.running
                    ? null
                    : viewModel.reset.execute,
              ),
              if (viewModel.saveFailed) ...[
                const SizedBox(height: SerenitySpacing.m),
                ErrorState(cause: l.homeSaveFailed, nextStep: l.homeTryAgain),
              ],
              const SizedBox(height: SerenitySpacing.l),
              supportSlot,
            ],
          ),
        ),
      ),
    );
  }
}
