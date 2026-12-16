class MetodePembayaran {
  int? id;
  String? code;
  String? namaMetode;
  String? namaBank;
  String? noRekening;

  MetodePembayaran({this.id, this.code, this.namaMetode, this.namaBank, this.noRekening, });

  factory MetodePembayaran.fromJson(Map<String, dynamic> json) => MetodePembayaran(
        id: num.tryParse('${json['id']}')?.toInt(),
        code: json['code']?.toString(),
        namaMetode: json['nama_metode']?.toString(),
        namaBank: json['nama_bank']?.toString(),
        noRekening: json['no_rekening']?.toString(),
      );

  Map<String, dynamic> toJson() => {
        if (code != null) 'code': code,
        'nama_metode': namaMetode,
        'nama_bank': namaBank,
        'no_rekening': noRekening,
      };
}
