import 'package:flutter_ecommerce_app/models/shop.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('memetakan pengguna DummyJSON menjadi toko', () {
    final shop = Shop.fromJson({
      'id': 1,
      'firstName': 'Emily',
      'lastName': 'Johnson',
      'phone': '+81 965-431-3024',
      'image': 'https://dummyjson.com/icon/emilys/128',
      'company': {'name': 'Dooley, Kozey and Cronin'},
    });

    expect(shop.id, 1);
    expect(shop.shopName, 'Dooley, Kozey and Cronin');
    expect(shop.ownerName, 'Emily Johnson');
    expect(shop.contactNumber, '+81 965-431-3024');
    expect(shop.imageUrl, 'https://dummyjson.com/icon/emilys/128');
  });

  test('memakai nilai cadangan saat company tidak ada', () {
    final shop = Shop.fromJson({'id': 2, 'firstName': 'Ada'});

    expect(shop.shopName, 'Unknown Shop');
    expect(shop.ownerName, 'Ada');
  });
}
