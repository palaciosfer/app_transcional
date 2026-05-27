class ProductEntity {
  final int? id;
  final String name;
  final String description;
  final double price;

  const ProductEntity({
    this.id,
    required this.name,
    required this.description,
    required this.price,
  });

  const ProductEntity.empty()
      : id = null,
        name = '',
        description = '',
        price = 0;

  ProductEntity copyWith({
    int? id,
    String? name,
    String? description,
    double? price,
  }) {
    return ProductEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
    );
  }
}
