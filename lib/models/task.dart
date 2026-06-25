import 'package:cloud_firestore/cloud_firestore.dart';

/// A single task document stored in Cloud Firestore.
///
/// Firestore collection: `tasks`
/// Each document contains: title, description, createdAt, uid (owner).
class Task {
  final String id; // Firestore document id
  final String title;
  final String description;
  final String uid; // owner user id (so a user only sees their own tasks)
  final DateTime? createdAt;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.uid,
    this.createdAt,
  });

  /// Build a Task from a Firestore document snapshot.
  factory Task.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? <String, dynamic>{};
    final ts = data['createdAt'];
    return Task(
      id: doc.id,
      title: (data['title'] ?? '') as String,
      description: (data['description'] ?? '') as String,
      uid: (data['uid'] ?? '') as String,
      createdAt: ts is Timestamp ? ts.toDate() : null,
    );
  }

  /// Convert to a map for writing to Firestore.
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'uid': uid,
      'createdAt': createdAt == null
          ? FieldValue.serverTimestamp()
          : Timestamp.fromDate(createdAt!),
    };
  }
}
