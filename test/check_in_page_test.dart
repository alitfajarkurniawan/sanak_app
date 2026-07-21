import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sanak_app/page/checkInPage.dart';

void main() {
  group('check-in helpers', () {
    test('membentuk doc id dari nama, tanggal, dan asal sekolah', () {
      final docId = buildCheckInDocId(
        nama: 'Ayu Putri',
        asalsekolah: 'SDN 1 Jakarta',
        tanggal: '2026-07-18',
      );

      expect(docId, 'ayu_putri_2026-07-18_sdn_1_jakarta');
    });

    test(
      'menyimpan identitas nama, tanggal, asal sekolah, dan status sholat',
      () {
        final payload = buildCheckInPayload(
          nama: 'Ayu',
          asalsekolah: 'SDN 1',
          tanggal: '2026-07-18',
          sholatKey: 'subuh',
          currentStatus: false,
          bonusBintang: 10,
        );

        expect(payload['nama'], 'Ayu');
        expect(payload['asalsekolah'], 'SDN 1');
        expect(payload['tanggal'], '2026-07-18');
        expect(payload['subuh'], true);
        expect(payload['totalBintang'], isA<FieldValue>());
      },
    );
  });
}
