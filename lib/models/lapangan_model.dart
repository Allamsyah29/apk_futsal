class Lapangan {
  final int id;
  final String nama;
  final String harga;
  final String imageUrl;
  final bool isAvailable;

  Lapangan({
    required this.id,
    required this.nama,
    required this.harga,
    required this.imageUrl,
    required this.isAvailable,
  });
}

// Data dummy lapangan
List<Lapangan> dummyLapangan = [
  Lapangan(
    id: 1,
    nama: 'Lapangan A - Indoor',
    harga: 'Rp 150.000',
    imageUrl: 'https://via.placeholder.com/150',
    isAvailable: true,
  ),
  Lapangan(
    id: 2,
    nama: 'Lapangan B - Outdoor',
    harga: 'Rp 120.000',
    imageUrl: 'https://via.placeholder.com/150',
    isAvailable: true,
  ),
  Lapangan(
    id: 3,
    nama: 'Lapangan C - VIP',
    harga: 'Rp 250.000',
    imageUrl: 'https://via.placeholder.com/150',
    isAvailable: false,
  ),
  Lapangan(
    id: 4,
    nama: 'Lapangan D - Mini',
    harga: 'Rp 100.000',
    imageUrl: 'https://via.placeholder.com/150',
    isAvailable: true,
  ),
];