import 'package:flutter/widgets.dart';

import 'catalog_repository.dart';

/// Menyebarkan [CatalogRepository] ke seluruh pohon widget.
///
/// Dipasang di atas MaterialApp sehingga layar yang dibuka lewat Navigator
/// tetap dapat menjangkaunya.
class CatalogScope extends InheritedWidget {
  const CatalogScope({
    super.key,
    required this.repository,
    required super.child,
  });

  final CatalogRepository repository;

  static CatalogRepository of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<CatalogScope>();
    assert(scope != null, 'CatalogScope tidak ditemukan di pohon widget');
    return scope!.repository;
  }

  @override
  bool updateShouldNotify(CatalogScope oldWidget) =>
      repository != oldWidget.repository;
}
