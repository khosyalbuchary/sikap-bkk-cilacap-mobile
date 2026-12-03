class UserModel {
  final String id;
  final String namaLengkap;
  final String email;
  final String nikAtauPaspor;
  final String role; // 'peserta' atau 'petugas'

  UserModel({
    required this.id,
    required this.namaLengkap,
    required this.email,
    required this.nikAtauPaspor,
    required this.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'].toString(),
      namaLengkap: json['nama_lengkap'] ?? '',
      email: json['email'] ?? '',
      nikAtauPaspor: json['nik_atau_paspor'] ?? '',
      role: json['role'] ?? 'peserta',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'nama_lengkap': namaLengkap,
        'email': email,
        'nik_atau_paspor': nikAtauPaspor,
        'role': role,
      };
}