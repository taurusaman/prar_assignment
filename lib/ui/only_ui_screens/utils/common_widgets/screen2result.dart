import 'package:flutter/material.dart';

class ResultCard extends StatelessWidget {
  const ResultCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text("Results",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 16),
          _ResultItem("Ear"),
          _ResultItem("Nose"),
          _ResultItem("Throat"),
          Spacer(),
          Text("Check again",
              style: TextStyle(color: Colors.blue)),
        ],
      ),
    );
  }
}

class _ResultItem extends StatelessWidget {
  final String label;

  const _ResultItem(this.label);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          const Icon(Icons.medical_services_outlined),
          const SizedBox(width: 8),
          Text(label),
        ],
      ),
    );
  }
}
