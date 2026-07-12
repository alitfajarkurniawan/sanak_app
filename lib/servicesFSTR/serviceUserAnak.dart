import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sanak_app/model/modelAddUserAnak.dart';

class ChildUserService {
  final CollectionReference _childCollection = FirebaseFirestore.instance
      .collection('child_users');

  // Simpan data pengguna anak baru
  Future<String> addChildUser(ModelAddUserAnak child) async {
    try {
      DocumentReference docRef = await _childCollection.add(child.toMap());
      return docRef.id;
    } catch (e) {
      throw Exception('Gagal menyimpan data anak: $e');
    }
  }

  // Ambil semua data anak berdasarkan parentId
  Stream<List<ModelAddUserAnak>> getChildrenByParent(String parentId) {
    return _childCollection
        .where('parentId', isEqualTo: parentId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map(
                    (doc) => ModelAddUserAnak.fromMap(
                      doc.id,
                      doc.data() as Map<String, dynamic>,
                    ),
                  )
                  .toList(),
        );
  }

  // Update data anak
  Future<void> updateChildUser(String id, Map<String, dynamic> data) async {
    await _childCollection.doc(id).update(data);
  }

  // Hapus data anak
  Future<void> deleteChildUser(String id) async {
    await _childCollection.doc(id).delete();
  }
}
