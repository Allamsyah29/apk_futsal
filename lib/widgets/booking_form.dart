import 'package:flutter/material.dart';

class BookingForm extends StatefulWidget {
  const BookingForm({super.key});

  @override
  State<BookingForm> createState() => _BookingFormState();
}

class _BookingFormState extends State<BookingForm> {
  final _formKey = GlobalKey<FormState>();
  String? selectedLapangan;
  String? selectedJam;
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Form Booking',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            // Dropdown Lapangan (Contoh ListView.custom)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedLapangan,
                  hint: const Text('Pilih Lapangan'),
                  isExpanded: true,
                  items: const [
                    DropdownMenuItem(
                      value: 'Lapangan A',
                      child: Text('Lapangan A - Indoor'),
                    ),
                    DropdownMenuItem(
                      value: 'Lapangan B',
                      child: Text('Lapangan B - Outdoor'),
                    ),
                    DropdownMenuItem(
                      value: 'Lapangan C',
                      child: Text('Lapangan C - VIP'),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedLapangan = value;
                    });
                  },
                ),
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Dropdown Jam (Contoh ListView.builder dalam dropdown)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedJam,
                  hint: const Text('Pilih Jam'),
                  isExpanded: true,
                  items: const [
                    DropdownMenuItem(
                      value: '08:00',
                      child: Text('08:00 - 09:00'),
                    ),
                    DropdownMenuItem(
                      value: '09:00',
                      child: Text('09:00 - 10:00'),
                    ),
                    DropdownMenuItem(
                      value: '13:00',
                      child: Text('13:00 - 14:00'),
                    ),
                    DropdownMenuItem(
                      value: '14:00',
                      child: Text('14:00 - 15:00'),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedJam = value;
                    });
                  },
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Tombol Booking (Contoh Row dengan Expanded)
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Booking berhasil!'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('Booking Sekarang'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}