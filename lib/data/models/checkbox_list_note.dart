import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

@immutable
class CheckboxListNote extends Equatable {
  final String id;
  final String text;
  final bool isChecked;
  final DateTime createdAt;
  final DateTime modifiedAt;

  const CheckboxListNote({
    required this.id,
    required this.text,
    required this.isChecked,
    required this.createdAt,
    required this.modifiedAt,
  });

  factory CheckboxListNote.fromMap(Map<String, dynamic> map) {
    return CheckboxListNote(
      id: map['id'] as String,
      text: map['text'] as String,
      isChecked: map['isChecked'] as bool,
      createdAt: DateTime.parse(map['createdAt'] as String),
      modifiedAt: DateTime.parse(map['modifiedAt'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'text': text,
      'isChecked': isChecked,
      'createdAt': createdAt.toIso8601String(),
      'modifiedAt': modifiedAt.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [id, text, isChecked, createdAt, modifiedAt];
}
