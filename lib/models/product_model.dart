class rating {
  final double rate;
  final int count;

  rating({required this.rate, required this.count});

  factory rating.fromJson(Map<String, dynamic> json) {
    return rating(
      rate: json['rate'].toDouble(),
      count: json['count'],
    );
  }
}

class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final rating rating;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      price: json['price'].toDouble(),
      description: json['description'],
      category: json['category'],
      image: json['image'],
      rating: rating.fromJson(json['rating']),
    );
  }
}

bool get isExspensive => price > 50;

String getShortTitle() {
  if (title.length > 35) {
    return title.substring(0, 35) + '...';
  } else {
    return title;
  }
}