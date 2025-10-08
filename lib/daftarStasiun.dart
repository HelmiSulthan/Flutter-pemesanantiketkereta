import 'package:flutter/material.dart';

class StationListScreen extends StatelessWidget {
  final String selectionType; // 'Asal' atau 'Tujuan'
  const StationListScreen({super.key, required this.selectionType});

  final List<String> stations = const [
    'Stasiun Gambir (GMR)',
    'Stasiun Pasar Senen (PSE)',
    'Stasiun Bandung (BD)',
    'Stasiun Surabaya Pasarturi (SBI)',
    'Stasiun Yogyakarta (YK)',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pilih Stasiun $selectionType'),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        itemCount: stations.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.train),
            title: Text(stations[index]),
            onTap: () {
              Navigator.pop(context, stations[index]);
            },
          );
        },
      ),
    );
  }
}