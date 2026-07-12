import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

CollectionReference conf = FirebaseFirestore.instance.collection("user_anak");

Future<void> updateLinkPP(
  String docname,
  String linkppt,
  BuildContext context,
) async {
  return conf
      .doc(docname)
      .update({'avatarUrl': linkppt})
      .then((value) async {
        // strk.update(data)

        // alertDialog(context, "PPT uploaded!", "", "info", () {
        //   Navigator.pop(context);
        //   Navigator.pop(context);
        // });
        // dialogOK(context, 'Ok', 'Berhasil');
      })
      .catchError((e) => print(e));
}
