import 'package:flutter/material.dart';
import '../models/fasilitas_model.dart';

// PASTIKAN NAMA CLASS INI = FasilitasList (bukan FasilitasGrid atau lainnya)
class FasilitasList extends StatelessWidget {
  const FasilitasList({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 0.9,
        ),
        itemCount: dummyFasilitas.length,
        itemBuilder: (context, index) {
          final fasilitas = dummyFasilitas[index];
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: fasilitas.tersedia ? Colors.green : Colors.grey,
                width: 1,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  fasilitas.icon,
                  color: fasilitas.tersedia ? Colors.green : Colors.grey,
                  size: 24,
                ),
                const SizedBox(height: 4),
                Text(
                  fasilitas.nama,
                  style: TextStyle(
                    fontSize: 10,
                    color: fasilitas.tersedia ? Colors.black : Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}