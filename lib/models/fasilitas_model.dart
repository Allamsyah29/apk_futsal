import 'package:flutter/material.dart';

class Fasilitas {
  final String nama;
  final IconData icon;
  final bool tersedia;

  Fasilitas({
    required this.nama,
    required this.icon,
    required this.tersedia,
  });
}

List<Fasilitas> dummyFasilitas = [
  Fasilitas(nama: 'Parkir Luas', icon: Icons.local_parking, tersedia: true),
  Fasilitas(nama: 'Musholla', icon: Icons.mosque, tersedia: true),
  Fasilitas(nama: 'Kantin', icon: Icons.restaurant, tersedia: true),
  Fasilitas(nama: 'Toilet', icon: Icons.wc, tersedia: true),
  Fasilitas(nama: 'Ruang Ganti', icon: Icons.meeting_room, tersedia: false),
  Fasilitas(nama: 'WiFi', icon: Icons.wifi, tersedia: true),
  Fasilitas(nama: 'Air Minum', icon: Icons.water_drop, tersedia: true),
  Fasilitas(nama: 'Kamera CCTV', icon: Icons.videocam, tersedia: true),
];