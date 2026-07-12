import 'package:cloud_firestore/cloud_firestore.dart';

class ModelAddUserAnak {
  final String? id;
  final String name;
  final int age;
  final String gender; // 'Laki-laki' / 'Perempuan'
  final String? avatarUrl;
  final String sekolah; // ID akun orang tua/wali yang login
  final DateTime createdAt;

  ModelAddUserAnak({
    this.id,
    required this.name,
    required this.age,
    required this.gender,
    this.avatarUrl,
    required this.sekolah,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // Konversi objek ke Map agar bisa disimpan ke Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'age': age,
      'gender': gender,
      'avatarUrl': avatarUrl,
      'sekolah': sekolah,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  // Konversi dari dokumen Firestore ke objek ModelAddUserAnak
  factory ModelAddUserAnak.fromMap(String id, Map<String, dynamic> map) {
    return ModelAddUserAnak(
      id: id,
      name: map['name'] ?? '',
      age: map['age'] ?? 0,
      gender: map['gender'] ?? '',
      avatarUrl: map['avatarUrl'],
      sekolah: map['sekolah'] ?? '',
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }
}
