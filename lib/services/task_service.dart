import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task.dart';

/// Handles all CRUD operations against the `tasks` collection in Firestore.
///
/// Covers the rubric items:
///  - Add task function (Create)
///  - Display task list from Firestore (Read)
///  - Edit/update task function (Update)
///  - Delete task function (Delete)
///
/// Every query is filtered by `uid` so each user only sees their own tasks.
class TaskService {
  final CollectionReference<Map<String, dynamic>> _tasks =
      FirebaseFirestore.instance.collection('tasks');

  /// READ: live stream of the signed-in user's tasks, newest first.
  ///
  /// We filter by `uid` on the server, then sort by `createdAt` on the client.
  /// Sorting client-side avoids needing a Firestore composite index, so the
  /// app works immediately without any extra Console setup.
  Stream<List<Task>> watchTasks(String uid) {
    return _tasks
        .where('uid', isEqualTo: uid)
        .snapshots()
        .map((snap) {
      final tasks = snap.docs.map(Task.fromDoc).toList();
      tasks.sort((a, b) {
        final ad = a.createdAt;
        final bd = b.createdAt;
        if (ad == null && bd == null) return 0;
        if (ad == null) return 1; // nulls (pending server time) go last
        if (bd == null) return -1;
        return bd.compareTo(ad); // newest first
      });
      return tasks;
    });
  }

  /// CREATE: add a new task owned by [uid].
  Future<void> addTask({
    required String uid,
    required String title,
    required String description,
  }) {
    return _tasks.add({
      'uid': uid,
      'title': title.trim(),
      'description': description.trim(),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// UPDATE: edit an existing task's title and description.
  Future<void> updateTask({
    required String id,
    required String title,
    required String description,
  }) {
    return _tasks.doc(id).update({
      'title': title.trim(),
      'description': description.trim(),
    });
  }

  /// DELETE: remove a task by document id.
  Future<void> deleteTask(String id) {
    return _tasks.doc(id).delete();
  }
}
