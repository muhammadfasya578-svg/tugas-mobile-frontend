class Produk {
  int? id;
  String? code;
  String? namaProduk;
  String? deskripsi;
  int? harga;
  int? kategoriId;
  int? suplaerId;

  Produk({this.id, this.code, this.namaProduk, this.deskripsi, this.harga, this.kategoriId, this.suplaerId, });

  factory Produk.fromJson(Map<String, dynamic> json) => Produk(
        id: num.tryParse('${json['id']}')?.toInt(),
        code: json['code']?.toString(),
        namaProduk: json['nama_produk']?.toString(),
        deskripsi: json['deskripsi']?.toString(),
        harga: num.tryParse('${json['harga']}')?.toInt(),
        kategoriId: num.tryParse('${json['kategori_id']}')?.toInt(),
        suplaerId: num.tryParse('${json['suplaer_id']}')?.toInt(),
      );

  Map<String, dynamic> toJson() => {
        if (code != null) 'code': code,
        'nama_produk': namaProduk,
        'deskripsi': deskripsi,
        'harga': harga,
        'kategori_id': kategoriId,
        'suplaer_id': suplaerId,
      };
}
