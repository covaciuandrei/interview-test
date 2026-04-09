import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

@immutable
class Note extends Equatable {
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;
  final DateTime modifiedAt;

  const Note({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.modifiedAt,
  });

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String),
      modifiedAt: DateTime.parse(map['modifiedAt'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'createdAt': createdAt.toIso8601String(),
      'modifiedAt': modifiedAt.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [id, title, description, createdAt, modifiedAt];
}
