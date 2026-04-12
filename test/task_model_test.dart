import 'package:flutter_test/flutter_test.dart';
import 'package:task_manager/models/task.dart';

void main() {
  test('Task.fromMap handles missing fields', () {
    final t = Task.fromMap('abc', {});
    expect(t.id, 'abc');
    expect(t.title, '');
    expect(t.isCompleted, false);
    expect(t.subtasks, isEmpty);
  });

  test('Task.toMap round-trip', () {
    final original = Task(
      id: '1',
      title: 'Buy milk',
      isCompleted: true,
      subtasks: const [
        {'id': 's1', 'title': 'Oat', 'isCompleted': false},
      ],
      createdAt: DateTime.utc(2026, 4, 1, 12),
    );
    final again = Task.fromMap(original.id, original.toMap());
    expect(again.title, original.title);
    expect(again.isCompleted, original.isCompleted);
    expect(again.subtasks.length, 1);
    expect(again.subtasks.first['title'], 'Oat');
  });

  test('Task.copyWith', () {
    final t = Task(
      id: 'x',
      title: 'A',
      createdAt: DateTime.now(),
    );
    final u = t.copyWith(isCompleted: true, title: 'B');
    expect(u.isCompleted, true);
    expect(u.title, 'B');
    expect(u.id, t.id);
    expect(u.createdAt, t.createdAt);
  });
}
