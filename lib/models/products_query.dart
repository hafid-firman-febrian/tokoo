/// Menerangkan daftar produk mana yang harus dibuka [ProductsScreen].
class ProductsQuery {
  const ProductsQuery.category(String slug)
      : categorySlug = slug,
        searchQuery = null;

  const ProductsQuery.search(String query)
      : categorySlug = null,
        searchQuery = query;

  final String? categorySlug;
  final String? searchQuery;
}
