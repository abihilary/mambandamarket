import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mambandamarket/Components/exit_leading.dart';

class _Step extends StatelessWidget {
  const _Step();
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(leading: exitLeading(context), title: const Text('Step')),
        body: const SizedBox(),
      );
}

Widget _app(String initial) => MaterialApp(
      initialRoute: initial,
      onGenerateInitialRoutes: (name) => [
        MaterialPageRoute(builder: (_) => const _Step(), settings: RouteSettings(name: name)),
      ],
      onGenerateRoute: (s) => MaterialPageRoute(
        settings: s,
        builder: (_) => s.name == '/home'
            ? const Scaffold(body: Text('HOME'))
            : const _Step(),
      ),
    );

void main() {
  testWidgets('a step that is the only screen gets a close button to home', (t) async {
    await t.pumpWidget(_app('/seller-onboard'));
    expect(find.byIcon(Icons.close), findsOneWidget);
    expect(find.byType(BackButton), findsNothing);
    await t.tap(find.byIcon(Icons.close));
    await t.pumpAndSettle();
    expect(find.text('HOME'), findsOneWidget);
  });

  testWidgets('a step opened on top of another keeps its back arrow', (t) async {
    await t.pumpWidget(MaterialApp(home: Builder(
      builder: (c) => TextButton(
        onPressed: () => Navigator.of(c).push(MaterialPageRoute(builder: (_) => const _Step())),
        child: const Text('open'),
      ),
    )));
    await t.tap(find.text('open'));
    await t.pumpAndSettle();
    expect(find.byIcon(Icons.close), findsNothing);
    expect(find.byType(BackButton), findsOneWidget);
  });
}
