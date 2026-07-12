import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

CollectionReference conf = FirebaseFirestore.instance.collection("user_anak");

Future<String> addUserAnak(
  String nama,
  String umur,
  String sekolah,
  String urlavatar,
  String gender,
  String idOrtu,
  BuildContext context,
) async {
  final value = await conf.add({
    'name': nama,
    'age': umur,
    'sekolah': sekolah,
    'avatarUrl': urlavatar,
    'gender': gender,
    'parentId': idOrtu,
  });

  final SharedPreferences prefs = await SharedPreferences.getInstance();
  prefs.setString('nama', nama);
  prefs.setString('umur', umur);
  prefs.setString('sekolah', sekolah);
  prefs.setString('urlavatar', urlavatar);
  prefs.setString('gender', gender);
  prefs.setString('idOrtu', idOrtu);
  prefs.setString('iddoc', value.id);

  return value.id.isNotEmpty ? value.id : "";
}
