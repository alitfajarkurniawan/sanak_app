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
  final documentReference =
      FirebaseFirestore.instance.collection('user_anak').doc();

  final docId = documentReference.id;
  conf.doc(docId).set({
    'docname': docId,
    'name': nama,
    'age': umur,
    'sekolah': sekolah,
    'avatarUrl': urlavatar,
    'gender': gender,
    'parentId': idOrtu,
    'progres_wudhuk': 0,
    'progres_sholat': 0,
    'progres_tebakgambar': [],
    'progres_susunpuz': [],
    'progres_bacaan': [],
    'progres_mengikuti': [],
  });

  final SharedPreferences prefs = await SharedPreferences.getInstance();
  prefs.setString('nama', nama);
  prefs.setString('umur', umur);
  prefs.setString('sekolah', sekolah);
  prefs.setString('urlavatar', urlavatar);
  prefs.setString('gender', gender);
  prefs.setString('idOrtu', idOrtu);
  prefs.setString('iddoc', docId);

  return docId.isNotEmpty ? docId : "";
}

  // return value.id.isNotEmpty ? value.id : "";

