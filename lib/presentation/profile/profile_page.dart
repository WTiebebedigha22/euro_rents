import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../home/home_page.dart';
import '../home/car_list_page.dart';
import 'edit_profile_card.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Map<String, dynamic>? _userData;
  bool _loading = true;
  int _selectedIndex = 2;

  @override
  void initState() { super.initState(); _fetchUserData(); }

  Future<void> _fetchUserData() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) { if (mounted) setState(() => _loading = false); return; }
    try {
      final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
      if (mounted) setState(() { _userData = doc.data() ?? {}; _loading = false; });
    } catch (e) {
      if (mounted) setState(() => _loading = false);
      debugPrint('Profile load failed: $e');
    }
  }

  Future<void> _edit() async {
    if (_userData == null) return;
    final result = await Navigator.push(context, MaterialPageRoute(builder: (_) => EditProfilePage(currentData: _userData!)));
    if (result == true) _fetchUserData();
  }

  Future<void> _signOut() async {
    await FirebaseAuth.instance.signOut();
    if (mounted) Navigator.of(context).popUntil((route) => route.isFirst);
  }

  void _navigate(int index) {
    setState(() => _selectedIndex = index);
    if (index == 0) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomePage()));
    if (index == 1) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const CarListPage()));
  }

  @override
  Widget build(BuildContext context) {
    final auth = FirebaseAuth.instance.currentUser;
    final data = _userData ?? {};
    final fullName = (data['name'] ?? '${data['firstName'] ?? ''} ${data['lastName'] ?? ''}').toString().trim();
    final email = (data['email'] ?? auth?.email ?? 'Not provided').toString();
    final phone = (data['phoneNumber'] ?? data['phone'] ?? auth?.phoneNumber ?? 'Not provided').toString();
    final username = (data['username'] ?? 'Add a username').toString();
    final photo = data['profilePic']?.toString();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      appBar: AppBar(backgroundColor: const Color(0xFFF6F7F9), title: const Text('My profile', style: TextStyle(fontWeight: FontWeight.w800)), actions: [
        IconButton(onPressed: _edit, icon: const Icon(Icons.edit_outlined)),
      ]),
      body: _loading ? const Center(child: CircularProgressIndicator()) : SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(width: double.infinity, padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: const Color(0xFF17191D), borderRadius: BorderRadius.circular(24)),
            child: Column(children: [
              CircleAvatar(radius: 42, backgroundColor: Colors.white24, backgroundImage: photo != null && photo.isNotEmpty ? NetworkImage(photo) : null,
                child: photo == null || photo.isEmpty ? const Icon(Icons.person_rounded, size: 42, color: Colors.white) : null),
              const SizedBox(height: 14),
              Text(fullName.isEmpty ? 'Welcome to Euro Rens' : fullName, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
              const SizedBox(height: 5),
              Text(email, style: const TextStyle(color: Colors.white70, fontSize: 13)),
              const SizedBox(height: 16),
              OutlinedButton.icon(onPressed: _edit, icon: const Icon(Icons.edit_outlined, size: 17), label: const Text('Edit profile'),
                style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white38), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)))),
            ]),
          ),
          const SizedBox(height: 26),
          const Text('PERSONAL INFORMATION', style: TextStyle(fontSize: 11, letterSpacing: 1.5, fontWeight: FontWeight.w800, color: Color(0xFF858B96))),
          const SizedBox(height: 12),
          _infoTile(Icons.alternate_email_rounded, 'Username', username),
          _infoTile(Icons.phone_outlined, 'Phone number', phone),
          _infoTile(Icons.badge_outlined, 'Account email', email),
          const SizedBox(height: 26),
          const Text('ACCOUNT', style: TextStyle(fontSize: 11, letterSpacing: 1.5, fontWeight: FontWeight.w800, color: Color(0xFF858B96))),
          const SizedBox(height: 12),
          Card(color: Colors.white, child: ListTile(leading: const Icon(Icons.logout_rounded, color: Color(0xFFD94B55)), title: const Text('Sign out', style: TextStyle(fontWeight: FontWeight.w700)), trailing: const Icon(Icons.chevron_right), onTap: _signOut)),
        ]),
      ),
      bottomNavigationBar: BottomNavigationBar(currentIndex: _selectedIndex, onTap: _navigate, type: BottomNavigationBarType.fixed, backgroundColor: Colors.white, selectedItemColor: const Color(0xFF17191D), unselectedItemColor: const Color(0xFF858B96),
        items: const [BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'), BottomNavigationBarItem(icon: Icon(Icons.directions_car_outlined), label: 'Cars'), BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile')]),
    );
  }

  Widget _infoTile(IconData icon, String label, String value) => Card(color: Colors.white, child: ListTile(
    leading: Container(width: 40, height: 40, decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(13)), child: Icon(icon, color: const Color(0xFF17191D), size: 19)),
    title: Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF858B96))), subtitle: Text(value.isEmpty ? 'Not provided' : value, style: const TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF17191D))),
  ));
}
