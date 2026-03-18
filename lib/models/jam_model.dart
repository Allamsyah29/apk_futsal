class JamBooking {
  final String waktu;
  final bool tersedia;

  JamBooking({
    required this.waktu,
    required this.tersedia,
  });
}

List<JamBooking> dummyJam = [
  JamBooking(waktu: '08:00 - 09:00', tersedia: true),
  JamBooking(waktu: '09:00 - 10:00', tersedia: true),
  JamBooking(waktu: '10:00 - 11:00', tersedia: false),
  JamBooking(waktu: '13:00 - 14:00', tersedia: true),
  JamBooking(waktu: '14:00 - 15:00', tersedia: true),
  JamBooking(waktu: '15:00 - 16:00', tersedia: false),
  JamBooking(waktu: '19:00 - 20:00', tersedia: true),
  JamBooking(waktu: '20:00 - 21:00', tersedia: true),
];