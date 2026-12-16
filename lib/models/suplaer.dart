class Suplaer {
  int? id;
  String? code;
  String? namaSuplaer;
  String? noHp;
  String? email;
  String? alamat;

  Suplaer({this.id, this.code, this.namaSuplaer, this.noHp, this.email, this.alamat, });

  factory Suplaer.fromJson(Map<String, dynamic> json) => Suplaer(
        id: num.tryParse('${json['id']}')?.toInt(),
        code: json['code']?.toString(),
        namaSuplaer: json['nama_suplaer']?.toString(),
        noHp: json['no_hp']?.toString(),
        email: json['email']?.toString(),
        alamat: json['alamat']?.toString(),
      );

  Map<String, dynamic> toJson() => {
        if (code != null) 'code': code,
        'nama_suplaer': namaSuplaer,
        'no_hp': noHp,
        'email': email,
        'alamat': alamat,
      };
}
