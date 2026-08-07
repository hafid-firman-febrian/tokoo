/// Produk dalam bentuk ringkas, dipakai pada grid daftar produk.
class ProductSummary {
  const ProductSummary({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.price,
    required this.discountPercentage,
  });

  final int id;
  final String title;
  final String thumbnail;
  final double price;
  final double discountPercentage;

  double get discountedPrice => price * (1 - discountPercentage / 100);

  factory ProductSummary.fromJson(Map<String, dynamic> json) => ProductSummary(
        id: json['id'] as int? ?? 0,
        title: json['title'] as String? ?? '',
        thumbnail: json['thumbnail'] as String? ?? '',
        price: (json['price'] as num?)?.toDouble() ?? 0,
        discountPercentage:
            (json['discountPercentage'] as num?)?.toDouble() ?? 0,
      );
}

/// Satu halaman hasil dari `/products`, `/products/category/...`,
/// atau `/products/search`.
class ProductPage {
  const ProductPage({required this.products, required this.total});

  final List<ProductSummary> products;
  final int total;

  factory ProductPage.fromJson(Map<String, dynamic> json) => ProductPage(
        products: (json['products'] as List<dynamic>? ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(ProductSummary.fromJson)
            .toList(),
        total: json['total'] as int? ?? 0,
      );
}
