class Transaksi {
  int? id;
  int? pelangganId;
  int? produkId;
  int? metodePembayaranId;
  int? jumlah;
  int? dibayar;
  String? catatan;
  String? code;
  int? totalHarga;
  int? kembalian;
  String? productName;
  String? pelangganName;
  int? hargaProduk;

  Transaksi({this.id, this.pelangganId, this.produkId, this.metodePembayaranId, this.jumlah, this.dibayar, this.catatan, this.code, this.totalHarga, this.kembalian, this.productName, this.pelangganName, this.hargaProduk});

  factory Transaksi.fromJson(Map<String, dynamic> json) => Transaksi(
        id: num.tryParse('${json['id']}')?.toInt(),
        pelangganId: num.tryParse('${json['pelanggan_id']}')?.toInt(),
        produkId: num.tryParse('${json['produk_id']}')?.toInt(),
        metodePembayaranId: num.tryParse('${json['metode_pembayaran_id']}')?.toInt(),
        jumlah: num.tryParse('${json['jumlah']}')?.toInt(),
        dibayar: num.tryParse('${json['dibayar']}')?.toInt(),
        catatan: json['catatan']?.toString(),
        code: json['code']?.toString(),
        totalHarga: num.tryParse('${json['total_harga']}')?.toInt(),
        kembalian: num.tryParse('${json['kembalian']}')?.toInt(),
        productName: json['produk']?['nama_produk'],
        pelangganName: json['pelanggan']?['nama_pelanggan'],
        hargaProduk: num.tryParse('${json['produk']?['harga']}')?.toInt(),
      );

  Map<String, dynamic> toJson() => {
        'pelanggan_id': pelangganId,
        'produk_id': produkId,
        'metode_pembayaran_id': metodePembayaranId,
        'jumlah': jumlah,
        'dibayar': dibayar,
        'catatan': catatan,
      };
}
