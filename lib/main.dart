import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grid 2x2 Kotak Hati + Teks',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My Frist App'),
        ),
        body: const Center(
          child: KotakGrid(), // memanggil grid lengkap
        ),
      ),
    );
  }
}

class KotakGrid extends StatelessWidget {
  const KotakGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Baris pertama
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            KotakCustom(color: Colors.blue,   label: 'Kotak 1'),
            SizedBox(width: 20),
            KotakCustom(color: Colors.blue,   label: 'Kotak 2'),
          ],
        ),
        const SizedBox(height: 20),
        // Baris kedua
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            KotakCustom(color: Colors.blue,   label: 'Kotak 3'),
            SizedBox(width: 20),
            KotakCustom(color: Colors.orange, label: 'Kotak 4'),
          ],
        ),
      ],
    );
  }
}

// Widget kustom: kotak + icon hati + teks
class KotakCustom extends StatelessWidget {
  final Color color;
  final String label;
  const KotakCustom({super.key, required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.black, width: 2),
          ),
          child: const Icon(
            Icons.favorite,
            color: Colors.red,
            size: 40,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}