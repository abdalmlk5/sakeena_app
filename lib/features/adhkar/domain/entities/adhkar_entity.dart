import 'package:equatable/equatable.dart';

class AdhkarEntity extends Equatable {
  final String text;
  final String description;
  final int count;
  final String reference;

  const AdhkarEntity({
    required this.text,
    required this.description,
    required this.count,
    required this.reference,
  });

  @override
  List<Object?> get props => [text, description, count, reference];
}
