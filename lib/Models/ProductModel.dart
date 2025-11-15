// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class Productmodel {
  String name;
  int id;
  String description;
  double price;
  String category;
  String image;
  Productmodel({
    required this.name,
    required this.id,
    required this.description,
    required this.price,
    required this.category,
    required this.image,
  });

  Productmodel copyWith({
    String? name,
    int? id,
    String? description,
    double? price,
    String? category,
    String? image,
  }) {
    return Productmodel(
      name: name ?? this.name,
      id: id ?? this.id,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      image: image ?? this.image,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'id': id,
      'description': description,
      'price': price,
      'category': category,
      'image': image,
    };
  }

  factory Productmodel.fromMap(Map<String, dynamic> map) {
    return Productmodel(
      name: map['name'] as String,
      id: map['id'] as int,
      description: map['description'] as String,
      price: map['price'] as double,
      category: map['category'] as String,
      image: map['image'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Productmodel.fromJson(String source) => Productmodel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Productmodel(name: $name, id: $id, description: $description, price: $price, category: $category, image: $image)';
  }

  @override
  bool operator ==(covariant Productmodel other) {
    if (identical(this, other)) return true;
  
    return 
      other.name == name &&
      other.id == id &&
      other.description == description &&
      other.price == price &&
      other.category == category &&
      other.image == image;
  }

  @override
  int get hashCode {
    return name.hashCode ^
      id.hashCode ^
      description.hashCode ^
      price.hashCode ^
      category.hashCode ^
      image.hashCode;
  }
}
