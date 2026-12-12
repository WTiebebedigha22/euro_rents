import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/models/car.dart';
import '../profile/profile_page.dart';
import 'car_detail_page.dart';
import 'home_page.dart';

class MarketplaceHomePage extends StatefulWidget {
  const MarketplaceHomePage({super.key});
  @override
  State<MarketplaceHomePage> createState() => _MarketplaceHomePageState();
}

class _MarketplaceHomePageState extends State<MarketplaceHomePage> {
  static const ink = Color(0xFF17191D);
  static const muted = Color(0xFF858B96);
  static const blue = Color(0xFF2D65F2);
  final search = TextEditingController();
  final Set<String> savedCars = {};
  String category = 'All';
  bool wishlistOnly = false;
  String sortOrder = 'Recommended';
  final categories = const ['All', 'Sedan', 'SUV', 'Coupe', 'Roadster', 'Wagon'];

  @override
  void dispose() { search.dispose(); super.dispose(); }
  void openBookings() => Navigator.push(context, MaterialPageRoute(builder: (_) => const HomePage()));
  void openProfile() => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfilePage()));
  void openCar(Car car) => Navigator.push(context, MaterialPageRoute(builder: (_) => CarDetailsPage(car: car)));

  Widget vehicleImage(Car car, {double? height}) {
    final source = car.imageUrl.trim();
    final fallback = Container(height: height, color: const Color(0xFFF0F1F3), child: const Center(child: Icon(Icons.directions_car_filled_rounded, size: 52, color: Color(0xFFB9BEC7))));
    if (source.isEmpty) return fallback;
    if (source.startsWith('http')) return Image.network(source, height: height, width: double.infinity, fit: BoxFit.contain, errorBuilder: (_, __, ___) => fallback);
    return Image.asset(source, height: height, width: double.infinity, fit: BoxFit.contain, errorBuilder: (_, __, ___) => fallback);
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      body: SafeArea(child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance.collection('cars').snapshots(),
        builder: (context, snapshot) {
          final cars = snapshot.data?.docs.map((doc) => Car.fromMap(doc.data(), doc.id)).toList() ?? <Car>[];
          final q = search.text.trim().toLowerCase();
          final filtered = cars.where((car) {
            final textMatch = q.isEmpty || car.name.toLowerCase().contains(q) || car.bodyType.toLowerCase().contains(q);
            final typeMatch = category == 'All' || car.bodyType.toLowerCase() == category.toLowerCase();
            return textMatch && typeMatch && (!wishlistOnly || savedCars.contains(car.id));
          }).toList()..sort((a, b) => sortOrder == 'Price: low to high' ? a.pricePerDay.compareTo(b.pricePerDay) : sortOrder == 'Price: high to low' ? b.pricePerDay.compareTo(a.pricePerDay) : 0);
          final featured = cars.where((car) => car.isAvailable).take(1).toList();
          return CustomScrollView(slivers: [
            SliverPadding(padding: const EdgeInsets.fromLTRB(20, 14, 20, 8), sliver: SliverToBoxAdapter(child: Row(children: [
              Container(width: 42, height: 42, decoration: BoxDecoration(color: ink, borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.directions_car_filled_rounded, color: Colors.white, size: 23)),
              const SizedBox(width: 11),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('EURO RENS', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w900, letterSpacing: 1.8, color: ink)),
                Text('Premium car rentals', style: GoogleFonts.inter(fontSize: 11, color: muted)),
              ])),
              IconButton(onPressed: openBookings, tooltip: 'My bookings', icon: const Icon(Icons.receipt_long_outlined, color: ink)),
              InkWell(onTap: openProfile, child: CircleAvatar(radius: 19, backgroundColor: const Color(0xFFE6EAF2), backgroundImage: user?.photoURL == null ? null : NetworkImage(user!.photoURL!), child: user?.photoURL == null ? const Icon(Icons.person_outline_rounded, color: ink) : null)),
            ]))),
            SliverPadding(padding: const EdgeInsets.fromLTRB(20, 16, 20, 0), sliver: SliverToBoxAdapter(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Find your\nperfect drive.', style: GoogleFonts.inter(fontSize: 32, height: 1.12, fontWeight: FontWeight.w800, letterSpacing: -1.2, color: ink)),
              const SizedBox(height: 9),
              Text('The right car makes every journey better.', style: GoogleFonts.inter(fontSize: 13, color: muted)),
              const SizedBox(height: 20),
              Container(height: 52, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE9EBEF))), child: TextField(
                controller: search, onChanged: (_) => setState(() {}), style: GoogleFonts.inter(fontSize: 13, color: ink),
                decoration: InputDecoration(hintText: 'Search cars, brands or body types', hintStyle: GoogleFonts.inter(fontSize: 12, color: muted), prefixIcon: const Icon(Icons.search_rounded, color: muted), suffixIcon: IconButton(onPressed: () { search.clear(); setState(() {}); }, icon: const Icon(Icons.close_rounded, color: muted)), border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(vertical: 16)),
              )),
            ]))),
            if (snapshot.connectionState == ConnectionState.waiting && cars.isEmpty)
              const SliverFillRemaining(child: Center(child: CircularProgressIndicator()))
            else if (snapshot.hasError)
              SliverPadding(padding: const EdgeInsets.all(24), sliver: SliverToBoxAdapter(child: Text('Unable to load cars right now.', style: GoogleFonts.inter(color: muted))))
            else ...[
              if (featured.isNotEmpty && q.isEmpty && !wishlistOnly && category == 'All')
                SliverPadding(padding: const EdgeInsets.fromLTRB(20, 22, 20, 0), sliver: SliverToBoxAdapter(child: Container(
                  height: 184, padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: ink, borderRadius: BorderRadius.circular(22)),
                  child: Stack(children: [
                    Positioned(right: -10, top: 12, bottom: 0, width: 205, child: Opacity(opacity: .95, child: vehicleImage(featured.first))),
                    Positioned.fill(child: Align(alignment: Alignment.centerLeft, child: SizedBox(width: 170, child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text('EDITOR’S PICK', style: GoogleFonts.inter(color: Colors.white70, fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 1)),
                      const SizedBox(height: 12),
                      Text('Make every\nmile memorable.', style: GoogleFonts.inter(color: Colors.white, fontSize: 21, height: 1.12, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 12),
                      GestureDetector(onTap: () => openCar(featured.first), child: Text('Explore car  →', style: GoogleFonts.inter(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700))),
                    ])))),
                  ]),
                ))),
              SliverPadding(padding: const EdgeInsets.fromLTRB(20, 26, 20, 8), sliver: SliverToBoxAdapter(child: Row(children: [
                Expanded(child: Text('Browse by category', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w800, color: ink))),
                TextButton(onPressed: () => setState(() { category = 'All'; wishlistOnly = false; }), child: Text('Reset', style: GoogleFonts.inter(color: blue, fontSize: 11))),
              ]))),
              SliverToBoxAdapter(child: SizedBox(height: 44, child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20), scrollDirection: Axis.horizontal, itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  final value = categories[i]; final selected = category == value && !wishlistOnly;
                  return ChoiceChip(label: Text(value), selected: selected, onSelected: (_) => setState(() { category = value; wishlistOnly = false; }), backgroundColor: Colors.white, selectedColor: ink, side: BorderSide(color: selected ? ink : const Color(0xFFE7E9ED)), labelStyle: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: selected ? Colors.white : muted), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)));
                },
              ))),
              SliverPadding(padding: const EdgeInsets.fromLTRB(20, 22, 20, 10), sliver: SliverToBoxAdapter(child: Row(children: [
                Expanded(child: Text(wishlistOnly ? 'Your wishlist' : 'Top deals', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w800, color: ink))),
                PopupMenuButton<String>(
                  tooltip: 'Sort vehicles',
                  initialValue: sortOrder,
                  onSelected: (value) => setState(() => sortOrder = value),
                  itemBuilder: (_) => const [
                    PopupMenuItem(value: 'Recommended', child: Text('Recommended')),
                    PopupMenuItem(value: 'Price: low to high', child: Text('Price: low to high')),
                    PopupMenuItem(value: 'Price: high to low', child: Text('Price: high to low')),
                  ],
                  icon: const Icon(Icons.swap_vert_rounded, color: ink),
                ),
                IconButton(onPressed: () => setState(() => wishlistOnly = !wishlistOnly), icon: Icon(wishlistOnly ? Icons.favorite_rounded : Icons.favorite_border_rounded, color: wishlistOnly ? Colors.redAccent : ink)),
              ]))),
              if (filtered.isEmpty)
                SliverPadding(padding: const EdgeInsets.all(28), sliver: SliverToBoxAdapter(child: Center(child: Text(wishlistOnly ? 'Your wishlist is empty.' : 'No cars match your search.', style: GoogleFonts.inter(color: muted)))))
              else
                SliverPadding(padding: const EdgeInsets.fromLTRB(20, 0, 20, 30), sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 14, childAspectRatio: .73),
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final car = filtered[index]; final saved = savedCars.contains(car.id);
                    return InkWell(borderRadius: BorderRadius.circular(18), onTap: () => openCar(car), child: Container(
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFEAECF0))),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Expanded(flex: 6, child: Stack(children: [
                          Positioned.fill(child: Padding(padding: const EdgeInsets.fromLTRB(7, 22, 7, 0), child: vehicleImage(car))),
                          Positioned(left: 10, top: 10, child: Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5), decoration: BoxDecoration(color: car.isAvailable ? const Color(0xFFEAF6EF) : const Color(0xFFFCECEC), borderRadius: BorderRadius.circular(20)), child: Text(car.isAvailable ? 'Available' : 'Booked', style: GoogleFonts.inter(fontSize: 9, color: car.isAvailable ? const Color(0xFF27834D) : Colors.redAccent, fontWeight: FontWeight.w700)))),
                          Positioned(right: 5, top: 4, child: IconButton(visualDensity: VisualDensity.compact, onPressed: () => setState(() { saved ? savedCars.remove(car.id) : savedCars.add(car.id); }), icon: Icon(saved ? Icons.favorite_rounded : Icons.favorite_border_rounded, size: 19, color: saved ? Colors.redAccent : ink))),
                        ])),
                        Expanded(flex: 4, child: Padding(padding: const EdgeInsets.fromLTRB(11, 4, 11, 10), child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.end, children: [
                          Text(car.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w800, color: ink)),
                          const SizedBox(height: 5),
                          Text(car.transmission + '  ·  ' + car.people.toString() + ' seats', maxLines: 1, overflow: TextOverflow.ellipsis, style: GoogleFonts.inter(fontSize: 9, color: muted)),
                          const Spacer(),
                          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                            Expanded(child: Text('£' + car.pricePerDay.toStringAsFixed(0), style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w900, color: ink))),
                            Text('/ day', style: GoogleFonts.inter(fontSize: 9, color: muted)),
                          ]),
                        ]))),
                      ]),
                    ));
                  }, childCount: filtered.length),
                )),
            ],
          ]);
        },
      )),
      bottomNavigationBar: Container(decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Color(0xFFEAECF0)))), child: SafeArea(child: Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
        _nav(Icons.explore_rounded, 'Explore', true, () {}),
        _nav(Icons.receipt_long_outlined, 'Bookings', false, openBookings),
        _nav(Icons.person_outline_rounded, 'Profile', false, openProfile),
      ])))),
    );
  }

  Widget _nav(IconData icon, String label, bool selected, VoidCallback onTap) => InkWell(onTap: onTap, child: Column(mainAxisSize: MainAxisSize.min, children: [
    Icon(icon, size: 21, color: selected ? blue : muted),
    const SizedBox(height: 3),
    Text(label, style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w700, color: selected ? blue : muted)),
  ]));
}
