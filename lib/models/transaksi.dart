class Transaksi {
  int? id;
  int? produkId;
  int? metodePembayaranId;
  int? jumlah;
  int? dibayar;
  String? catatan;
  String? code;
  int? totalHarga;
  int? kembalian;
  String? productName;

  Transaksi({this.id, this.produkId, this.metodePembayaranId, this.jumlah, this.dibayar, this.catatan, this.code, this.totalHarga, this.kembalian, this.productName});

  factory Transaksi.fromJson(Map<String, dynamic> json) => Transaksi(
        id: num.tryParse('${json['id']}')?.toInt(),
        produkId: num.tryParse('${json['produk_id']}')?.toInt(),
        metodePembayaranId: num.tryParse('${json['metode_pembayaran_id']}')?.toInt(),
        jumlah: num.tryParse('${json['jumlah']}')?.toInt(),
        dibayar: num.tryParse('${json['dibayar']}')?.toInt(),
        catatan: json['catatan']?.toString(),
        code: json['code']?.toString(),
        totalHarga: num.tryParse('${json['total_harga']}')?.toInt(),
        kembalian: num.tryParse('${json['kembalian']}')?.toInt(),
        productName: json['produk']?['nama_produk'],
      );

  Map<String, dynamic> toJson() => {
        'produk_id': produkId,
        'metode_pembayaran_id': metodePembayaranId,
        'jumlah': jumlah,
        'dibayar': dibayar,
        'catatan': catatan,
      };
}
