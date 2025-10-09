// lib/models/ticket_model.dart

import 'package:intl/intl.dart';

class TicketModel {
  final String id;
  final String trainName;
  final String trainClass;
  final double price;
  final String departureStation;
  final String arrivalStation;
  final DateTime departureDate;
  final String departureTime;
  final String arrivalTime;

  TicketModel({
    required this.trainName,
    required this.trainClass,
    required this.price,
    required this.departureStation,
    required this.arrivalStation,
    required this.departureDate,
    required this.departureTime,
    required this.arrivalTime,
  }) : id = 'TICKET-${DateTime.now().millisecondsSinceEpoch}';

  String get formattedPrice {
    return NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    ).format(price);
  }

  String get formattedDate {
    return DateFormat('EEEE, dd MMMM yyyy', 'id_ID').format(departureDate);
  }

  String get route {
    final asalShort = departureStation.substring(
      departureStation.indexOf('(') + 1,
      departureStation.indexOf(')'),
    );
    final tujuanShort = arrivalStation.substring(
      arrivalStation.indexOf('(') + 1,
      arrivalStation.indexOf(')'),
    );
    return '$asalShort - $tujuanShort';
  }

  // Getter untuk menggabungkan tanggal dan waktu keberangkatan menjadi satu objek DateTime
  DateTime get fullDepartureDateTime {
    final timeParts = departureTime.split(':');
    final hour = int.parse(timeParts[0]);
    final minute = int.parse(timeParts[1]);
    return DateTime(
      departureDate.year,
      departureDate.month,
      departureDate.day,
      hour,
      minute,
    );
  }
}
