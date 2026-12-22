import 'package:flutter_test/flutter_test.dart';
import 'package:vokie/LessonState.dart';
import 'package:vokie/vokable.dart';

void main() {
  group('LessonState progress', () {
    test('returns zero for an empty lesson', () {
      expect(LessonState().progress, 0);
    });

    test('returns zero when the completion threshold is not positive', () {
      final state = LessonState()
        ..lesson.add(Vokabel('hola', 'hello'))
        ..correctCountForDone = 0;

      expect(state.progress, 0);
    });

    test('calculates progress from the number of correct answers', () {
      final state = LessonState()
        ..lesson.addAll([
          Vokabel('hola', 'hello')..correct = 1,
          Vokabel('gracias', 'thanks')..correct = 1,
        ]);

      expect(state.progress, 25);
    });

    test('does not exceed 100 percent', () {
      final state = LessonState()
        ..lesson.add(Vokabel('hola', 'hello')..correct = 20);

      expect(state.progress, 100);
    });

    test('does not become negative', () {
      final state = LessonState()
        ..lesson.add(Vokabel('hola', 'hello')..wrong = 10);

      expect(state.progress, 0);
    });
  });
}
