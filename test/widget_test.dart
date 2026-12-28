import 'package:flutter_test/flutter_test.dart';
import 'package:hello_idroid/main.dart';

void main() {
  testWidgets('Hello iDroid counter test', (WidgetTester tester) async {
    // 启动应用
    await tester.pumpWidget(const HelloIDroidApp());

    // 检查初始页面
    expect(find.text('Hello iDroid!'), findsOneWidget);
    expect(find.text('Button clicked: 0 times'), findsOneWidget);

    // 点击按钮
    await tester.tap(find.text('Click Me'));
    await tester.pump();

    // 检查数字是否更新
    expect(find.text('Button clicked: 1 times'), findsOneWidget);
  });
}
