import 'package:flutter/material.dart';
import '../models/jam_model.dart';

class JamList extends StatelessWidget {
  const JamList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: dummyJam.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final jam = dummyJam[index];
          return Container(
            width: 100,
            decoration: BoxDecoration(
              color: jam.tersedia ? Colors.green.shade50 : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: jam.tersedia ? Colors.green.shade200 : Colors.grey.shade300,
                width: 1,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  jam.tersedia ? Icons.access_time : Icons.access_time_filled,
                  color: jam.tersedia ? Colors.green : Colors.grey,
                  size: 28,
                ),
                const SizedBox(height: 8),
                Text(
                  jam.waktu,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: jam.tersedia ? Colors.black87 : Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: jam.tersedia ? Colors.green : Colors.grey,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    jam.tersedia ? 'Tersedia' : 'Penuh',
                    style: const TextStyle(
                      fontSize: 8,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}