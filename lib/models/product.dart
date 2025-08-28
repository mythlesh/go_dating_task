class Product {
  int? id;
  String? name;
  String? description;

  Product({this.id, this.name, this.description});

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
  };

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'],
    name: json['name'],
    description: json['description'],
  );
}
