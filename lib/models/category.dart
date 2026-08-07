/// Satu kategori produk dari `/products/categories`.
class Category {
  const Category({required this.slug, required this.name});

  final String slug;
  final String name;

  /// DummyJSON tidak menyediakan gambar kategori, jadi seluruh kategori
  /// memakai aset lokal ini.
  static const String placeholderImage = 'assets/images/ic_category_image.png';

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        slug: json['slug'] as String? ?? '',
        name: json['name'] as String? ?? '',
      );
}
