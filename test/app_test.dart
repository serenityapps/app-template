import 'package:app_template/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serenity_core/serenity_core.dart';
import 'package:serenity_core/testing.dart';

void main() {
  testWidgets('starts with the placeholder screen', (tester) async {
    await tester.pumpWidget(
      TemplateApp(controller: SupportPromptController(memoryPrefs())),
    );
    expect(find.text('Replace this screen with the app.'), findsOneWidget);
    expect(find.text(SupportNoticeStrings.english.title), findsNothing);
  });

  testWidgets('shows the support notice once after 10 minutes', (tester) async {
    final controller = SupportPromptController(memoryPrefs());
    await controller.addUsage(const Duration(minutes: 10));

    await tester.pumpWidget(TemplateApp(controller: controller));
    await tester.pump(const Duration(seconds: 31));
    expect(find.text(SupportNoticeStrings.english.title), findsOneWidget);

    await tester.tap(find.text(SupportNoticeStrings.english.decline));
    await tester.pump();
    expect(find.text(SupportNoticeStrings.english.title), findsNothing);
    expect(controller.choice, SupportChoice.decline);
    expect(controller.shouldShow, isFalse);
  });
}
