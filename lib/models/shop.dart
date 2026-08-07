/// Sebuah "toko", diturunkan dari `/users` milik DummyJSON.
///
/// DummyJSON tidak memiliki konsep toko. Pemetaan ini disengaja: nama
/// perusahaan pengguna dipakai sebagai nama toko agar tab Shops tetap terisi.
class Shop {
  const Shop({
    required this.id,
    required this.shopName,
    required this.ownerName,
    required this.contactNumber,
    required this.imageUrl,
  });

  final int id;
  final String shopName;
  final String ownerName;
  final String contactNumber;
  final String imageUrl;

  factory Shop.fromJson(Map<String, dynamic> json) {
    final company = json['company'] as Map<String, dynamic>?;
    final firstName = json['firstName'] as String? ?? '';
    final lastName = json['lastName'] as String? ?? '';

    return Shop(
      id: json['id'] as int? ?? 0,
      shopName: company?['name'] as String? ?? 'Unknown Shop',
      ownerName: '$firstName $lastName'.trim(),
      contactNumber: json['phone'] as String? ?? '',
      imageUrl: json['image'] as String? ?? '',
    );
  }
}
