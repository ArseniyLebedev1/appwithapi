import 'package:appwithapi/main.dart';
import 'package:flutter_test/flutter_test.dart';

class FakePostsRepository implements PostsRepository {
  @override
  Future<List<Post>> fetchPosts() async {
    return const [
      Post(
        userId: 1,
        id: 1,
        title: 'Тестовый пост',
        body: 'Данные успешно получены и отображены на главном экране.',
      ),
    ];
  }
}

void main() {
  testWidgets('shows posts from repository', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp(repository: FakePostsRepository()));
    await tester.pumpAndSettle();

    expect(find.text('Посты из API'), findsOneWidget);
    expect(find.text('Тестовый пост'), findsOneWidget);
    expect(
      find.text('Данные успешно получены и отображены на главном экране.'),
      findsOneWidget,
    );
  });
}
