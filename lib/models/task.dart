/// A task document synced with Firestore.
///
/// [subtasks] stores plain maps: `{ 'id', 'title', 'isCompleted' }`.
class Task {
  final String id;
  final String title;
  final bool isCompleted;
  final List<Map<String, dynamic>> subtasks;
  final DateTime createdAt;

  Task({
    required this.id,
    required this.title,
    this.isCompleted = false,
    this.subtasks = const [],
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'title': title,
        'isCompleted': isCompleted,
        'subtasks': subtasks,
        'createdAt': createdAt.toIso8601String(),
      };

  factory Task.fromMap(String id, Map<String, dynamic> data) {
    final raw = data['subtasks'];
    List<Map<String, dynamic>> parsed;
    if (raw is List) {
      parsed = raw
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList();
    } else {
      parsed = const [];
    }
    return Task(
      id: id,
      title: data['title'] as String? ?? '',
      isCompleted: data['isCompleted'] as bool? ?? false,
      subtasks: parsed,
      createdAt: DateTime.tryParse(data['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  Task copyWith({
    String? title,
    bool? isCompleted,
    List<Map<String, dynamic>>? subtasks,
  }) =>
      Task(
        id: id,
        title: title ?? this.title,
        isCompleted: isCompleted ?? this.isCompleted,
        subtasks: subtasks ?? this.subtasks,
        createdAt: createdAt,
      );
}
