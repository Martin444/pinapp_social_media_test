import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinapp_social_media_test/features/posts/data/models/post_model.dart';
import 'package:pinapp_social_media_test/features/posts/presentation/widgets/post_item.dart';
import 'package:pinapp_social_media_test/features/posts/providers/posts_provider.dart';

void main() {
  group('PostItem Widget', () {
    late Post testPost;

    setUp(() {
      testPost = const Post(
        id: 1,
        userId: 1,
        title: 'Test Post Title',
        body: 'This is the body of the test post.',
        isLiked: false,
      );
    });

    Widget createWidgetUnderTest(Post post) {
      return ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: PostItem(post: post),
          ),
        ),
      );
    }

    testWidgets('should display post title', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest(testPost));

      expect(find.text('Test Post Title'), findsOneWidget);
    });

    testWidgets('should display unlike icon when isLiked is false', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest(testPost));

      final iconFinder = find.byIcon(Icons.favorite_border);
      expect(iconFinder, findsOneWidget);
    });

    testWidgets('should display "Me gusta" text when unliked', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest(testPost));

      expect(find.text('Me gusta'), findsOneWidget);
    });

    testWidgets('should display liked icon when isLiked is true', (WidgetTester tester) async {
      final likedPost = testPost.copyWith(isLiked: true);
      await tester.pumpWidget(createWidgetUnderTest(likedPost));

      final iconFinder = find.byIcon(Icons.favorite);
      expect(iconFinder, findsOneWidget);
    });

    testWidgets('should display "Te gusta" text when liked', (WidgetTester tester) async {
      final likedPost = testPost.copyWith(isLiked: true);
      await tester.pumpWidget(createWidgetUnderTest(likedPost));

      expect(find.text('Te gusta'), findsOneWidget);
    });

    testWidgets('should render Card and ListTile', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest(testPost));

      expect(find.byType(Card), findsOneWidget);
      expect(find.byType(ListTile), findsOneWidget);
    });

    testWidgets('should display chevron icon', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest(testPost));

      expect(find.byIcon(Icons.chevron_right), findsOneWidget);
    });

    testWidgets('should handle very long titles with ellipsis', (WidgetTester tester) async {
      final longTitlePost = testPost.copyWith(
        title:
            'This is a very long title that should be handled properly by the widget without causing overflow errors or display issues',
      );

      await tester.pumpWidget(createWidgetUnderTest(longTitlePost));

      expect(find.textContaining('This is a very long title'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('should render Hero widget for title animation', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest(testPost));

      final heroFinder = find.byType(Hero);
      expect(heroFinder, findsOneWidget);

      final hero = tester.widget<Hero>(heroFinder);
      expect(hero.tag, 'post-title-${testPost.id}');
    });

    testWidgets('should update like state from provider', (WidgetTester tester) async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            home: Scaffold(
              body: PostItem(post: testPost),
            ),
          ),
        ),
      );

      // Verify initial state (unliked)
      expect(find.byIcon(Icons.favorite_border), findsOneWidget);
      expect(find.text('Me gusta'), findsOneWidget);

      // Toggle like in provider
      container.read(postsLikesProvider.notifier).toggleLike(1, false);
      await tester.pump();

      // Verify UI updated
      expect(find.byIcon(Icons.favorite), findsOneWidget);
      expect(find.text('Te gusta'), findsOneWidget);
    });

    testWidgets('should display red icon and text when liked', (WidgetTester tester) async {
      final likedPost = testPost.copyWith(isLiked: true);
      await tester.pumpWidget(createWidgetUnderTest(likedPost));

      final icon = tester.widget<Icon>(find.byIcon(Icons.favorite));
      expect(icon.color, Colors.red);

      final textWidget = tester.widget<Text>(find.text('Te gusta'));
      expect(textWidget.style?.color, Colors.red);
    });

    testWidgets('should display grey icon and text when unliked', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest(testPost));

      final icon = tester.widget<Icon>(find.byIcon(Icons.favorite_border));
      expect(icon.color, Colors.grey);

      final textWidget = tester.widget<Text>(find.text('Me gusta'));
      expect(textWidget.style?.color, Colors.grey);
    });
  });
}
