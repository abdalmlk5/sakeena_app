import 'package:equatable/equatable.dart';

class Dhikr extends Equatable {
  final String text;
  final String translation;
  final String? description;
  final int count;
  final String? reference;

  const Dhikr({
    required this.text,
    this.translation = '',
    this.description,
    required this.count,
    this.reference,
  });

  factory Dhikr.fromJson(Map<String, dynamic> json) {
    return Dhikr(
      text: json['text'] as String,
      count: json['count'] as int,
      translation: (json['translation'] as String?) ?? '',
      description: json['description'] as String?,
      reference: json['reference'] as String?,
    );
  }

  @override
  List<Object?> get props => [text, translation, description, count, reference];
}

class AdhkarCategory extends Equatable {
  final String id;
  final String title;
  final List<Dhikr> adhkar;

  const AdhkarCategory({
    required this.id,
    required this.title,
    required this.adhkar,
  });

  @override
  List<Object?> get props => [id, title, adhkar];
}
