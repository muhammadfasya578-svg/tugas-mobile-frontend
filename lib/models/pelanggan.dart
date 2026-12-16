class Pelanggan {
  int? id;
  String? code;
  String? namaPelanggan;
  String? noHp;
  String? alamat;

  Pelanggan({
    this.id,
    this.code,
    this.namaPelanggan,
    this.noHp,
    this.alamat,
  });

  factory Pelanggan.fromJson(Map<String, dynamic> json) => Pelanggan(
        id: num.tryParse('${json['id']}')?.toInt(),
        code: json['code']?.toString(),
        namaPelanggan: json['nama_pelanggan']?.toString(),
        noHp: json['no_hp']?.toString(),
        alamat: json['alamat']?.toString(),
      );

  Map<String, dynamic> toJson() => {
        if (code != null) 'code': code,
        'nama_pelanggan': namaPelanggan,
        'no_hp': noHp,
        'alamat': alamat,
      };
}
