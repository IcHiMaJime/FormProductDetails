class ProductData {
  final String productName;
  final int serialNumber;
  final double price;
  final String category;

  ProductData({
    required this.productName,
    required this.serialNumber,
    required this.price,
    required this.category,
  });

  // Factory constructor para sa pag-convert ng form data (String) papuntang int/double
  factory ProductData.fromForm(Map<String, dynamic> data) {
    return ProductData(
      productName: data['productName'] as String,
      serialNumber: data['serialNumber'] as int,
      price: data['price'] as double,
      category: data['category'] as String,
    );
  }

  // Ginagamit ito para sa submission summary sa ResultDialog
  @override
  String toString() {
    return 'Product Name: $productName\n'
        'Serial Number: $serialNumber\n'
        'Price: \$$price\n'
        'Category: $category';
  }
}