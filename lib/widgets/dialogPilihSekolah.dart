import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:ndialog/ndialog.dart' as ndialog;
import 'package:sizer/sizer.dart';

CollectionReference dataUnitkerja = FirebaseFirestore.instance.collection(
  'sekolah',
);

Future<void> dialogPilihSekolah(
  BuildContext context,
  TextEditingController namaSekolah,
) async {
  QuerySnapshot querySnapshot = await dataUnitkerja.get();
  List? datajenjang = querySnapshot.docs.map((doc) => doc.data()).toList();
  List? datajenjangBack = querySnapshot.docs.map((doc) => doc.data()).toList();

  await ndialog.NDialog(
    dialogStyle: ndialog.DialogStyle(titleDivider: true),
    // title: Divider(),
    content: StatefulBuilder(
      builder: (BuildContext context, setState) {
        return SizedBox(
          height: 55.h,
          width: 50.w,
          child: Container(
            child: Column(
              children: [
                Container(
                  child: Container(
                    margin: EdgeInsets.only(top: 10.sp, bottom: 10.sp),
                    width: 55.w,
                    height: 6.h,
                    child: TextField(
                      onChanged: (value) {
                        List? results = [];
                        // List? resultsBup = dataPegawai;
                        if (value.isEmpty) {
                          setState(() {
                            datajenjang = datajenjangBack;
                            results = datajenjangBack;
                          });
                        } else {
                          results =
                              datajenjang
                                  ?.where(
                                    (name) => name["nama_sekolah"]
                                        .toLowerCase()
                                        .contains(value.toLowerCase()),
                                  )
                                  .toList();
                          // we use the toLowerCase() method to make it case-insensitive
                          setState(() {
                            datajenjang = results;
                          });
                        }

                        // Refresh the UI
                      },
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Cari',
                        hintStyle: TextStyle(fontSize: 14.sp),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 40.h,
                  width: 70.w,
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const ScrollPhysics(),
                    itemCount: datajenjang!.length,
                    itemBuilder: (BuildContext context, int index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () {
                              setState(() {
                                namaSekolah.text =
                                    '${datajenjang![index]["nama_sekolah"]}';
                              });
                              Navigator.pop(context);
                            },
                            child: ListTile(
                              leading: Icon(
                                color: Colors.orange[700],
                                IconsaxPlusBold.building_4,
                                size: 20.sp,
                              ),
                              title: Text(
                                datajenjang![index]["nama_sekolah"].toString(),
                                style: GoogleFonts.poppins(
                                  fontSize: 16.sp,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  ).show(context);
}
