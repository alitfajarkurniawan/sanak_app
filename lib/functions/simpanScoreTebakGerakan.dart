import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:ndialog/ndialog.dart';
import 'package:sanak_app/functions/formatTgl.dart';

CollectionReference akendpab = FirebaseFirestore.instance.collection(
  "score_tebak_gerakans",
);

Future<void> simpanScoreTebakGerakan(
  BuildContext contextt,
  String asalSekolah,
  String idSiswa,
  String namaSiswa,
  int score,
) async {
  return akendpab
      .doc()
      .set({
        'asal_sekolah': asalSekolah,
        'id_siswa': idSiswa,
        'nama_siswa': namaSiswa,
        'score': score,
        'tgl_main': getFormattedDateNow(),
        'stmp_tgl_main': FieldValue.serverTimestamp(),
      })
      .then((value) {
        // dialogAlert(contextt, "Data Tersimpan");

        return value;
      })
      .catchError(
        (e) {
          // print("Error $e");
          const Dialog(child: Text("gagal")).show(contextt);
        },

        // dialogAlert(contextt, "Error $e")
      );
}
