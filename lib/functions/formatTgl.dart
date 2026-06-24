import 'package:intl/intl.dart';

String getFormattedDateNow() {
  DateTime now = DateTime.now(); // Mengambil tanggal & waktu hari ini
  DateFormat formatter = DateFormat(
    'dd-MM-yyyy',
  ); // Mengatur format yang diinginkan
  return formatter.format(now); // Mengonversi DateTime ke String
}
