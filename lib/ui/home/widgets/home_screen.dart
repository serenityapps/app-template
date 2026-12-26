import 'package:flutter/widgets.dart';
import 'package:serenity_ui/serenity_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../view_models/home_view_model.dart';

/// The sample screen: a counter with one primary action (D12). Replace with
/// the app's first screen.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.viewModel});

  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SerenityScaffold(
      title: l.appTitle,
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
          ],
        ),
      ),
    );
  }
}
