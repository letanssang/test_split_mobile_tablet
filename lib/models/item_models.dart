import 'package:equatable/equatable.dart';

class ItemListModel extends Equatable {
  final String id;
  final String title;
  final String shortDescription;

  const ItemListModel({
    required this.id,
    required this.title,
    required this.shortDescription,
  });

  @override
  List<Object> get props => [id, title, shortDescription];
}

class ItemDetailModel extends Equatable {
  final String id;
  final String title;
  final String fullDescription;
  final String extraData; // Example of extra field

  const ItemDetailModel({
    required this.id,
    required this.title,
    required this.fullDescription,
    required this.extraData,
  });

  @override
  List<Object> get props => [id, title, fullDescription, extraData];
}
