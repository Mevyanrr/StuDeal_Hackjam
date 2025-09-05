class ProductModel {
  final String id;
  final String title;
  final String description;
  final double price;
  final String imageUrl;
  final String sellerId;
  final DateTime createdAt;
  final String? universitas;
  final bool isCheckout; 

  ProductModel({
    this.id = '',
    this.title = '',
    this.description = '',
    this.price = 0,
    this.imageUrl = '',
    this.sellerId = '',
    DateTime? createdAt,
    this.universitas,
    this.isCheckout = false,
    
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'price': price, 
      'imageUrl': imageUrl,
      'sellerId': sellerId,
      'createdAt': createdAt.toIso8601String(),
      'universitas': universitas,
      'isCheckout' : isCheckout
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map, {String id = ''}) {
    return ProductModel(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] is int)
          ? (map['price'] as int).toDouble()
          : (map['price'] is double)
          ? map['price'] as double
          : double.tryParse(map['price'].toString().replaceAll('.', '')) ?? 0,
      imageUrl: map['imageUrl'] ?? '',
      sellerId: map['sellerId'] ?? '',
      createdAt: DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
      isCheckout: map['isCheckout'] ?? false,
      universitas: map['universitas'] ?? '',
    );
  }
}
