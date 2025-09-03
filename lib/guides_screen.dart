import 'package:flutter/material.dart';

class GuidesScreen extends StatelessWidget {
  const GuidesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Guides"),),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          guideCard("Fin whale", "Balaenoptera Physalus", "2:55 hrs",
              "assets/finawhale.png"),
          guideCard("North pacific right whale", "Eubalaena Japonica", "1:40 hrs",
              "assets/killerwhale.png"),
          guideCard("Killer whale", "Orcinus orca", "2:20 hrs",
              "assets/northwhale.png"),
        ],
      ),
    );
  }

  Widget guideCard(String title, String subtitle, String duration, String img) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Image.asset(img, height: 220, width: double.infinity, fit: BoxFit.cover),
          Positioned(
            top: 10,
            right: 10,
            child: Container(
              color: Colors.black54,
              padding: const EdgeInsets.all(4),
              child: Text(duration, style: const TextStyle(color: Colors.white)),
            ),
          ),
          Positioned(
            bottom: 10,
            left: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold)),
                Text(subtitle, style: const TextStyle(color: Colors.white)),
              ],
            ),
          )
        ],
      ),
    );
  }
}