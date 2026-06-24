import 'package:cloud_firestore/cloud_firestore.dart';

Future<List> getSoalTebakGambar() async {
  QuerySnapshot myDoc =
      await FirebaseFirestore.instance.collection("soaltebakgambar").get();
  List<DocumentSnapshot> myDocCount = myDoc.docs;

  return myDocCount;
}
