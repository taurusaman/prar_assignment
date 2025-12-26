import 'package:flutter/material.dart';
import 'package:prar/ui/only_ui_screens/second_ui_screen_result.dart';
import 'package:prar/ui/only_ui_screens/utils/common_widgets/screen2result.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    final horizontalPadding = isSmallScreen ? 12.0 : 24.0;
    return Scaffold(
      appBar: _appBar(),
      body: Padding(
        padding: EdgeInsets.all(horizontalPadding),
        child: GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const ResultsScreen()));
          },
          child: LayoutBuilder(
            builder: (context, constraints) {
              if (isSmallScreen) {
                // Stack vertically for small screens
                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _tabs(),
                      const SizedBox(height: 16),
                      _profilePhoto(isSmall: true),
                      const SizedBox(height: 16),
                      _nameCard(),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(child: _genderCard()),
                          const SizedBox(width: 12),
                          Expanded(child: _heightWeightCard()),
                          const SizedBox(width: 12),
                          Expanded(child: _bmiCard()),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _contactCard(),
                    ],
                  ),
                );
              } else {
                // Original layout for larger screens
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _tabs(),
                    const SizedBox(height: 24),
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // LEFT SIDE
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                IntrinsicHeight(
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _profilePhoto(),
                                      const SizedBox(width: 24),
                                      Expanded(child: _nameCard()),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 24),
                                IntrinsicHeight(
                                  child: Row(
                                    children: [
                                      Expanded(child: _genderCard()),
                                      const SizedBox(width: 24),
                                      Expanded(child: _heightWeightCard()),
                                      const SizedBox(width: 24),
                                      Expanded(child: _bmiCard()),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 24),
                          // RIGHT SIDE
                          SizedBox(
                            width: 300,
                            child: _contactCard(),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }
            },
          ),
        ),
      ),
    );
  }

  /* -------------------- APP BAR on top of the app all tym -------------------- */

  PreferredSizeWidget _appBar() {
    return AppBar(
      backgroundColor: const Color(0xFFF5F6F8),
      elevation: 0,
      leading: const Padding(
        padding: EdgeInsets.all(8),
        child: CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(Icons.arrow_back, color: Colors.black),
        ),
      ),
      title: const Text(
        'Your Profile',
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Color(0xFF4FACFE), Color(0xFF00C6FB)],
              ),
            ),
            child: const Icon(Icons.graphic_eq, color: Colors.white),
          ),
        ),
      ],
    );
  }

  /* ----------------------------- TOP BAR ----------------------------- */

  Widget _topBar() {
    return Row(
      children: [
        const CircleAvatar(
          radius: 22,
          backgroundColor: Colors.white,
          child: Icon(Icons.arrow_back),
        ),
        const SizedBox(width: 12),
        const Text(
          'Your Profile',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        const Spacer(),
        Container(
          width: 44,
          height: 44,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [Color(0xFF4FACFE), Color(0xFF00C6FB)],
            ),
          ),
          child: const Icon(Icons.graphic_eq, color: Colors.white),
        ),
      ],
    );
  }

  /* ----------------------------- all tabss ----------------------------- */
 
  Widget _tabs() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: const [
        _Tab('Profile', icon: Icons.person_outline, active: true),
        _Tab('Allergies', icon: Icons.settings_outlined),
        _Tab('Care Team', icon: Icons.medical_services_outlined),
        _Tab('Sharing', icon: Icons.group_outlined),
        _Tab('Ausa Connect', icon: Icons.phone_android_outlined),
      ],
    );
  }

  /* ----------------------------- personal patient photo ----------------------------- */

  Widget _profilePhoto({bool isSmall = false}) {
    return Stack(
      children: [
        Container(
          width: isSmall ? 120 : 220,
          height: isSmall ? 120 : 220,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(isSmall ? 16 : 28),
            image: const DecorationImage(
              image: NetworkImage(
                'https://images.unsplash.com/photo-1544005313-94ddf0286df2',
              ),
              fit: BoxFit.cover,
            ),
            boxShadow: [_shadow()],
          ),
        ),
        Positioned(
          top: isSmall ? 6 : 12,
          right: isSmall ? 6 : 12,
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: const Icon(Icons.more_horiz),
          ),
        ),
      ],
    );
  }

  /* ----------------------------- Name Card with other detaiols ----------------------------- */

  Widget _nameCard() {
    return _card(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Lucy O’Neil',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 12),
                Text('Your conditions', style: TextStyle(color: Colors.grey)),
                SizedBox(height: 6),
                Text(
                  'Diabetes, Heart Condition, Cholesterol',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          const Icon(Icons.edit, color: Colors.blue),
        ],
      ),
    );
  }

  /* ----------------------------- gender and otherrr ----------------------------- */

  Widget _genderCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          _Label('Gender'),
          SizedBox(height: 6),
          Text(
            'Female',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 18),
          _Label('Birthday'),
          SizedBox(height: 6),
          Text(
            'Sep 22, 1980   67',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  /* ----------------------------- h & W ----------------------------- */

  Widget _heightWeightCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _Label('Height'),
          const SizedBox(height: 6),
          const Text(
            '5’ 7”',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          Row(children: [_chip('ft in', active: true), _chip('cm')]),
          const Divider(height: 28),
          const _Label('Weight'),
          const SizedBox(height: 6),
          const Text(
            '176 lbs',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  /* ----------------------------- bmii ----------------------------- */

  Widget _bmiCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          _Label('BMI'),
          SizedBox(height: 10),
          Text(
            '26.8',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 4),
          Text('Healthy Weight'),
        ],
      ),
    );
  }

  /* ----------------------------- contact card ----------------------------- */

  Widget _contactCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          _Label('Phone'),
          _Value('+1 (202) 555-0198'),
          SizedBox(height: 18),
          _Label('Email'),
          _Value('grace@hellomed.com'),
          SizedBox(height: 18),
          _Label('Address'),
          _Value('2731 Nixon Rd\nAnn Arbor, MI 48105'),
        ],
      ),
    );
  }

  /* ----------------------------- other seperated needed widgets/ helpers ----------------------------- */

  Widget _card({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [_shadow()],
      ),
      child: child,
    );
  }

  static BoxShadow _shadow() => BoxShadow(
    color: Colors.black.withOpacity(0.06),
    blurRadius: 20,
    offset: const Offset(0, 10),
  );

  Widget _chip(String text, {bool active = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: active ? const Color(0xFFF1F3F6) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text(text),
    );
  }
}

/* ----------------------------- comon smalll widgets ----------------------------- */

class _Tab extends StatelessWidget {
  final String text;
  final IconData icon;
  final bool active;

  const _Tab(this.text, {required this.icon, this.active = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: active ? const Color(0xFF2F6BFF) : Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: active ? [] : [_ProfileShadow.light],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: active ? Colors.white : Colors.black),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: active ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text, style: const TextStyle(color: Colors.grey));
  }
}

class _Value extends StatelessWidget {
  final String text;
  const _Value(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text, style: const TextStyle(fontWeight: FontWeight.w600));
  }
}

class _ProfileShadow {
  static BoxShadow get light =>
      BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10);
}
