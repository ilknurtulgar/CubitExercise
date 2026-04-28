import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../common/enum/todo_status.dart';

class TodoModel {
  final String id;
  final String userId;
  final String title;
  final String subtitle;
  final bool isDone;
  final DateTime createdAt;
  final TodoStatus status;

  TodoModel({
    required this.id,
    required this.createdAt,
    required this.isDone,
    required this.status,
    required this.subtitle,
    required this.title,
    required this.userId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'subtitle': subtitle,
      'isDone': isDone,
      'createdAt': Timestamp.fromDate(createdAt),
      'status': status.name,
    };
  }

  factory TodoModel.fromMap(Map<String, dynamic> map) {
    return TodoModel(
      id: map['id'],
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      isDone: map['isDone'] ?? false,
      status: TodoStatus.values.firstWhere(
        (e) => e.name == map['status'],
        orElse: () => TodoStatus.canWait,
      ),
      subtitle: map['subtitle'],
      title: map['title'],
      userId: map['userId'],
    );
  }
}
