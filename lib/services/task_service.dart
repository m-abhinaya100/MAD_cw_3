import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/task.dart';

/// All Firestore access for tasks lives here (not in widgets).
class TaskService {
  TaskService([FirebaseFirestore? firestore])
      : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  static const String collectionName = 'tasks';

  CollectionReference<Map<String, dynamic>> get _col =>
      _db.collection(collectionName);

  Stream<List<Task>> streamTasks() {
    return _col.orderBy('createdAt').snapshots().map((snapshot) {
      return snapshot.docs
          .map((d) => Task.fromMap(d.id, d.data()))
          .toList();
    });
  }

  Future<void> addTask(String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;
    await _col.add({
      'title': trimmed,
      'isCompleted': false,
      'subtasks': <Map<String, dynamic>>[],
      'createdAt': DateTime.now().toIso8601String(),
    });
  }

  Future<void> updateTask(Task task) async {
    await _col.doc(task.id).update(task.toMap());
  }

  Future<void> toggleComplete(Task task) async {
    await _col.doc(task.id).update({'isCompleted': !task.isCompleted});
  }

  Future<void> deleteTask(String taskId) async {
    await _col.doc(taskId).delete();
  }

  Future<void> addSubtask(String taskId, String subtaskTitle) async {
    final t = subtaskTitle.trim();
    if (t.isEmpty) return;
    final doc = _col.doc(taskId);
    await _db.runTransaction((tx) async {
      final snap = await tx.get(doc);
      if (!snap.exists) return;
      final data = snap.data()!;
      final list = List<Map<String, dynamic>>.from(
        (data['subtasks'] as List?)?.map((e) => Map<String, dynamic>.from(e as Map)) ??
            const [],
      );
      list.add({
        'id': DateTime.now().microsecondsSinceEpoch.toString(),
        'title': t,
        'isCompleted': false,
      });
      tx.update(doc, {'subtasks': list});
    });
  }

  Future<void> removeSubtask(String taskId, String subtaskId) async {
    final doc = _col.doc(taskId);
    await _db.runTransaction((tx) async {
      final snap = await tx.get(doc);
      if (!snap.exists) return;
      final data = snap.data()!;
      final list = List<Map<String, dynamic>>.from(
        (data['subtasks'] as List?)?.map((e) => Map<String, dynamic>.from(e as Map)) ??
            const [],
      );
      list.removeWhere((m) => m['id'] == subtaskId);
      tx.update(doc, {'subtasks': list});
    });
  }

  Future<void> toggleSubtaskComplete(
    String taskId,
    String subtaskId,
    bool current,
  ) async {
    final doc = _col.doc(taskId);
    await _db.runTransaction((tx) async {
      final snap = await tx.get(doc);
      if (!snap.exists) return;
      final data = snap.data()!;
      final list = List<Map<String, dynamic>>.from(
        (data['subtasks'] as List?)?.map((e) => Map<String, dynamic>.from(e as Map)) ??
            const [],
      );
      final i = list.indexWhere((m) => m['id'] == subtaskId);
      if (i < 0) return;
      list[i] = {...list[i], 'isCompleted': !current};
      tx.update(doc, {'subtasks': list});
    });
  }
}
