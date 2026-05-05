import 'package:equatable/equatable.dart';

class Event extends Equatable {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String location;
  final String imageUrl;
  final String category;
  final int availableSeats;

  const Event({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.location,
    required this.imageUrl,
    this.category = 'General',
    this.availableSeats = 20,
  });

  @override
  List<Object?> get props => [id, title, description, date, location, imageUrl, category, availableSeats];
}
