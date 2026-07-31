class PhoneListing {
  final String id;
  final String name;
  final String price;
  final String condition;
  final String description;
  final String? imagePath;
  final String? sellerEmail;
  final bool isUserListing;

  const PhoneListing({
    required this.id,
    required this.name,
    required this.price,
    required this.condition,
    this.description = '',
    this.imagePath,
    this.sellerEmail,
    this.isUserListing = false,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'model': name,
        'name': name,
        'price': price,
        'condition': condition,
        'description': description,
        'imagePath': imagePath,
        'sellerEmail': sellerEmail,
        'isUserListing': isUserListing,
      };

  factory PhoneListing.fromMap(Map<dynamic, dynamic> map) {
    return PhoneListing(
      id: map['id']?.toString() ?? map['model']?.toString() ?? '',
      name: map['name']?.toString() ?? map['model']?.toString() ?? '',
      price: map['price']?.toString() ?? '',
      condition: map['condition']?.toString() ?? 'Good',
      description: map['description']?.toString() ?? '',
      imagePath: map['imagePath']?.toString(),
      sellerEmail: map['sellerEmail']?.toString(),
      isUserListing: map['isUserListing'] == true,
    );
  }

  PhoneListing copyWith({
    String? id,
    String? name,
    String? price,
    String? condition,
    String? description,
    String? imagePath,
    String? sellerEmail,
    bool? isUserListing,
  }) {
    return PhoneListing(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      condition: condition ?? this.condition,
      description: description ?? this.description,
      imagePath: imagePath ?? this.imagePath,
      sellerEmail: sellerEmail ?? this.sellerEmail,
      isUserListing: isUserListing ?? this.isUserListing,
    );
  }
}
