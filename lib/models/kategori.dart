class Kategori {
  int? id;
  String? code;
  String? namaKategori;
  String? deskripsi;

  Kategori({this.id, this.code, this.namaKategori, this.deskripsi, });

  factory Kategori.fromJson(Map<String, dynamic> json) => Kategori(
        id: num.tryParse('${json['id']}')?.toInt(),
        code: json['code']?.toString(),
        namaKategori: json['nama_kategori']?.toString(),
        deskripsi: json['deskripsi']?.toString(),
      );

  Map<String, dynamic> toJson() => {
        if (code != null) 'code': code,
        'nama_kategori': namaKategori,
        'deskripsi': deskripsi,
      };
}
