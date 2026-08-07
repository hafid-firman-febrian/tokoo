/// Sebuah merek, diturunkan di sisi klien.
///
/// DummyJSON tidak memiliki endpoint merek. Daftar merek dibentuk dari
/// field `brand` pada setiap produk. Penyaringan wajib dilakukan: 92 dari
/// 194 produk tidak memiliki merek sama sekali.
class Brand {
  const Brand({required this.name, required this.imageUrl});

  final String name;
  final String imageUrl;

  static List<Brand> deriveFrom(List<dynamic> rawProducts) {
    final byName = <String, Brand>{};

    for (final raw in rawProducts) {
      if (raw is! Map<String, dynamic>) continue;

      final name = (raw['brand'] as String?)?.trim();
      if (name == null || name.isEmpty) continue;

      byName.putIfAbsent(
        name,
        () => Brand(name: name, imageUrl: raw['thumbnail'] as String? ?? ''),
      );
    }

    return byName.values.toList()..sort((a, b) => a.name.compareTo(b.name));
  }
}
