import 'package:flutter/foundation.dart';

class LabModel{
  final String id;
  final String name;
  final String image;
  final String status;
  final num price;
  final String description;
  final String category;
  LabModel ({ required this.id,required this.name, required this.image, required this.status, required this.price, required this.description, required this.category });
  factory LabModel.fromJson(Map<String, dynamic> json)
  {
    return LabModel(
      id: json['_id'],
      name: json['name'],
      image: json['image'],
      status: json['status'],
      price: json['price'],
      description: json['description'],
      category: json['category'],
    );
  }
}
