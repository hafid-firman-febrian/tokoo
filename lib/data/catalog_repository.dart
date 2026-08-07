import '../models/brand.dart';
import '../models/category.dart';
import '../models/product_detail.dart';
import '../models/product_summary.dart';
import '../models/shop.dart';
import 'api_client.dart';

/// Satu-satunya pintu masuk data katalog.
///
/// Dibuat abstract agar dapat dipalsukan pada pengujian widget tanpa HTTP.
abstract class CatalogRepository {
  Future<List<Category>> fetchCategories();

  Future<ProductPage> fetchProducts({
    String? categorySlug,
    String? query,
    int limit = 20,
    int skip = 0,
  });

  Future<ProductDetail> fetchProductDetail(int id);

  Future<List<Brand>> fetchBrands();

  Future<List<Shop>> fetchShops({int limit = 15});
}

class HttpCatalogRepository implements CatalogRepository {
  HttpCatalogRepository({ApiClient? client}) : _api = client ?? ApiClient();

  final ApiClient _api;

  @override
  Future<List<Category>> fetchCategories() async {
    final raw = await _api.getJsonList('/products/categories');
    return raw
        .whereType<Map<String, dynamic>>()
        .map(Category.fromJson)
        .toList();
  }

  @override
  Future<ProductPage> fetchProducts({
    String? categorySlug,
    String? query,
    int limit = 20,
    int skip = 0,
  }) async {
    final params = <String, String>{'limit': '$limit', 'skip': '$skip'};

    final String path;
    if (query != null && query.isNotEmpty) {
      path = '/products/search';
      params['q'] = query;
    } else if (categorySlug != null && categorySlug.isNotEmpty) {
      path = '/products/category/$categorySlug';
    } else {
      path = '/products';
    }

    return ProductPage.fromJson(await _api.getJson(path, query: params));
  }

  @override
  Future<ProductDetail> fetchProductDetail(int id) async =>
      ProductDetail.fromJson(await _api.getJson('/products/$id'));

  @override
  Future<List<Brand>> fetchBrands() async {
    // limit=0 mengembalikan seluruh 194 produk dalam satu permintaan.
    final page = await _api.getJson(
      '/products',
      query: {'limit': '0', 'select': 'brand,thumbnail'},
    );
    return Brand.deriveFrom(page['products'] as List<dynamic>? ?? const []);
  }

  @override
  Future<List<Shop>> fetchShops({int limit = 15}) async {
    final page = await _api.getJson(
      '/users',
      query: {
        'limit': '$limit',
        'select': 'firstName,lastName,phone,image,company',
      },
    );
    return (page['users'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(Shop.fromJson)
        .toList();
  }
}
