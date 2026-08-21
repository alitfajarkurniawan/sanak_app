import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> updateProgress({
  required String docId,
  required String fieldName,
  required dynamic value,
}) async {
  try {
    await FirebaseFirestore.instance.collection('user_anak').doc(docId).update({
      fieldName: value,
    });
    print('Berhasil memperbarui $fieldName pada dokumen $docId');
  } on FirebaseException catch (e) {
    print('Error Firestore [${e.code}]: ${e.message}');
    rethrow;
  } catch (e) {
    print('Terjadi kesalahan: $e');
    rethrow;
  }
}
