import 'spec.dart';

class Dimensions {
  const Dimensions({
    required this.width,
    required this.height,
    required this.depth,
  });

  final double width;
  final double height;
  final double depth;

  factory Dimensions.fromJson(Map<String, dynamic>? json) => Dimensions(
        width: (json?['width'] as num?)?.toDouble() ?? 0,
        height: (json?['height'] as num?)?.toDouble() ?? 0,
        depth: (json?['depth'] as num?)?.toDouble() ?? 0,
      );
}

/// Produk lengkap dari `/products/<id>`.
///
/// Struktur `product_variants` / `attributes` / `product_specifications`
/// milik API lama diratakan menjadi satu objek. Bagian "Specification"
/// pada UI kini disintesis dari field-field di bawah.
class ProductDetail {
  const ProductDetail({
    required this.id,
    required this.title,
    required this.description,
    required this.brand,
    required this.category,
    required this.sku,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.weight,
    required this.images,
    required this.tags,
    required this.thumbnail,
    required this.warrantyInformation,
    required this.shippingInformation,
    required this.availabilityStatus,
    required this.dimensions,
  });

  final int id;
  final String title;
  final String description;
  final String brand;
  final String category;
  final String sku;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final double weight;
  final List<String> images;
  final List<String> tags;
  final String thumbnail;
  final String warrantyInformation;
  final String shippingInformation;
  final String availabilityStatus;
  final Dimensions dimensions;

  double get discountedPrice => price * (1 - discountPercentage / 100);

  /// Gambar utama, atau null bila produk tidak punya gambar sama sekali.
  String? get primaryImage {
    if (images.isNotEmpty) return images.first;
    if (thumbnail.isNotEmpty) return thumbnail;
    return null;
  }

  List<Spec> get specifications => <Spec>[
        Spec('SKU', sku),
        Spec('Weight', '$weight'),
        Spec(
          'Dimensions',
          '${dimensions.width} x ${dimensions.height} x ${dimensions.depth}',
        ),
        Spec('Warranty', warrantyInformation),
        Spec('Shipping', shippingInformation),
        Spec('Availability', availabilityStatus),
        Spec('Stock', '$stock'),
        Spec('Rating', rating.toStringAsFixed(2)),
      ];

  factory ProductDetail.fromJson(Map<String, dynamic> json) => ProductDetail(
        id: json['id'] as int? ?? 0,
        title: json['title'] as String? ?? '',
        description: json['description'] as String? ?? '',
        brand: json['brand'] as String? ?? '',
        category: json['category'] as String? ?? '',
        sku: json['sku'] as String? ?? '',
        price: (json['price'] as num?)?.toDouble() ?? 0,
        discountPercentage:
            (json['discountPercentage'] as num?)?.toDouble() ?? 0,
        rating: (json['rating'] as num?)?.toDouble() ?? 0,
        stock: json['stock'] as int? ?? 0,
        weight: (json['weight'] as num?)?.toDouble() ?? 0,
        images: (json['images'] as List<dynamic>? ?? const [])
            .whereType<String>()
            .toList(),
        tags: (json['tags'] as List<dynamic>? ?? const [])
            .whereType<String>()
            .toList(),
        thumbnail: json['thumbnail'] as String? ?? '',
        warrantyInformation: json['warrantyInformation'] as String? ?? '',
        shippingInformation: json['shippingInformation'] as String? ?? '',
        availabilityStatus: json['availabilityStatus'] as String? ?? '',
        dimensions:
            Dimensions.fromJson(json['dimensions'] as Map<String, dynamic>?),
      );
}
