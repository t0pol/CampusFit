class AktivitasFisik {
  final int? id;
  final int userId;
  final DateTime tanggal;
  final int langkah;
  final double jarakTempuh;
  final double kalori;
  final int durasiAktivitas;
  final double akselerasi;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  AktivitasFisik({
    this.id,
    required this.userId,
    required this.tanggal,
    required this.langkah,
    required this.jarakTempuh,
    required this.kalori,
    required this.durasiAktivitas,
    required this.akselerasi,
    this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'tanggal': tanggal.toString().split(' ')[0],
      'langkah': langkah,
      'jarakTempuh': jarakTempuh,
      'kalori': kalori,
      'durasiAktivitas': durasiAktivitas,
      'akselerasi': akselerasi,
      'createdAt': createdAt?.toString() ?? DateTime.now().toString(),
      'updatedAt': updatedAt?.toString() ?? DateTime.now().toString(),
    };
  }

  factory AktivitasFisik.fromMap(Map<String, dynamic> map) {
    return AktivitasFisik(
      id: map['id'] as int?,
      userId: map['userId'] as int,
      tanggal: DateTime.parse(map['tanggal'] as String),
      langkah: map['langkah'] as int? ?? 0,
      jarakTempuh: (map['jarakTempuh'] as num?)?.toDouble() ?? 0.0,
      kalori: (map['kalori'] as num?)?.toDouble() ?? 0.0,
      durasiAktivitas: map['durasiAktivitas'] as int? ?? 0,
      akselerasi: (map['akselerasi'] as num?)?.toDouble() ?? 0.0,
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'] as String)
          : null,
      updatedAt: map['updatedAt'] != null
          ? DateTime.parse(map['updatedAt'] as String)
          : null,
    );
  }

  AktivitasFisik copyWith({
    int? id,
    int? userId,
    DateTime? tanggal,
    int? langkah,
    double? jarakTempuh,
    double? kalori,
    int? durasiAktivitas,
    double? akselerasi,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AktivitasFisik(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      tanggal: tanggal ?? this.tanggal,
      langkah: langkah ?? this.langkah,
      jarakTempuh: jarakTempuh ?? this.jarakTempuh,
      kalori: kalori ?? this.kalori,
      durasiAktivitas: durasiAktivitas ?? this.durasiAktivitas,
      akselerasi: akselerasi ?? this.akselerasi,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
