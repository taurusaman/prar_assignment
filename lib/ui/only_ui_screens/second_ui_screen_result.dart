import 'package:flutter/material.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 900;

          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F3F6),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  children: [
                    _header(context),
                    const SizedBox(height: 24),

                    Expanded(
                      child: isWide
                          ? Row(
                              children: [
                                _leftPanel(context),
                                const SizedBox(width: 24),
                                Expanded(child: _rightDevice()),
                              ],
                            )
                          : Column(
                              children: [
                                _leftPanel(context),
                                const SizedBox(height: 24),
                                _rightDevice(),
                              ],
                            ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /* ------------------------------- header wal section ------------------------------- */

  Widget _header(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: const BoxDecoration(
            color: Colors.green,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.shield, color: Colors.white),
        ),
        const SizedBox(width: 12),
        const Text(
          'Results',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const Spacer(),
        TextButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.calendar_month),
          label: const Text('Schedule an appointment'),
        ),
        const SizedBox(width: 12),
        TextButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.open_in_new),
          label: const Text('Other Tests'),
        ),
      ],
    );
  }

  /* ----------------------------- left wala ----------------------------- */

  Widget _leftPanel(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _entHeader(),
          const SizedBox(height: 16),

          _resultTile(Icons.earbuds, 'Ear'),
          const SizedBox(height: 12),
          _resultTile(Icons.face, 'Nose'),
          const SizedBox(height: 12),
          _audioTile(),

          const Spacer(),

          Center(
            child: TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.refresh),
              label: const Text('Check again'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _entHeader() {
    return Row(
      children: [
        const Text(
          'ENT',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F3F6),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: const [
              Text('After Use Care'),
              SizedBox(width: 6),
              Icon(Icons.info_outline, size: 16),
            ],
          ),
        )
      ],
    );
  }

  Widget _resultTile(IconData icon, String title) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FB),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon),
          const SizedBox(width: 12),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _audioTile() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FB),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(Icons.record_voice_over),
          const SizedBox(width: 12),
          const Text('Throat'),
          const Spacer(),
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.play_arrow),
          ),
          const SizedBox(width: 8),
          const Text('0:56'),
        ],
      ),
    );
  }

  /* ---------------------------- right side panel ---------------------------- */

  Widget _rightDevice() {
    return Center(
      child: Image.network(
        'https://imgs.search.brave.com/6x2qbutso9_NdsDiVroPF7cfaZF5t1GmVbeCfs3XTUc/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly93d3cu/c2h1dHRlcnN0b2Nr/LmNvbS9pbWFnZS1w/aG90by9lcXVpcG1l/bnQtbWVkaWNhbC1k/ZXZpY2VzLW9wZXJh/dGluZy1yb29tLTI2/MG53LTc1MjM5OTA3/NC5qcGc',
        fit: BoxFit.contain,
      ),
    );
  }
}