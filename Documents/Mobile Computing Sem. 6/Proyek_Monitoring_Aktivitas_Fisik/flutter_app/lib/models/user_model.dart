class User {
  final int? id;
  final String nama;
  final String npm;
  final double beratBadan;
  final int usia;
  final String gender;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  User({
    this.id,
    required this.nama,
    required this.npm,
    required this.beratBadan,
    required this.usia,
    required this.gender,
    this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'npm': npm,
      'beratBadan': beratBadan,
      'usia': usia,
      'gender': gender,
      'createdAt': createdAt?.toString() ?? DateTime.now().toString(),
      'updatedAt': updatedAt?.toString() ?? DateTime.now().toString(),
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      npm: map['npm'] as String,
      beratBadan: (map['beratBadan'] as num).toDouble(),
      usia: map['usia'] as int,
      gender: map['gender'] as String,
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'] as String)
          : null,
      updatedAt: map['updatedAt'] != null
          ? DateTime.parse(map['updatedAt'] as String)
          : null,
    );
  }

  User copyWith({
    int? id,
    String? nama,
    String? npm,
    double? beratBadan,
    int? usia,
    String? gender,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      npm: npm ?? this.npm,
      beratBadan: beratBadan ?? this.beratBadan,
      usia: usia ?? this.usia,
      gender: gender ?? this.gender,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
