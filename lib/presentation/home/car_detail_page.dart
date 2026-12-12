import 'package:euro_rens/presentation/booking/booking_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/models/car.dart';

class CarDetailsPage extends StatelessWidget {
  final Car car;
  const CarDetailsPage({super.key, required this.car});

  Widget _carImage() {
    final source = car.imageUrl.trim();
    const fallback = Center(child: Icon(Icons.directions_car_filled_rounded, size: 110, color: Color(0xFFB9BEC7)));
    if (source.isEmpty) return fallback;
    if (source.startsWith('http')) return Image.network(source, fit: BoxFit.contain, width: double.infinity, errorBuilder: (_, __, ___) => fallback);
    return Image.asset(source, fit: BoxFit.contain, width: double.infinity, errorBuilder: (_, __, ___) => fallback);
  }

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF17191D), muted = Color(0xFF858B96), blue = Color(0xFF2D65F2);
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      appBar: AppBar(backgroundColor: const Color(0xFFF6F7F9), foregroundColor: ink, elevation: 0, title: Text('Vehicle details', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w800))),
      body: ListView(padding: const EdgeInsets.fromLTRB(20, 8, 20, 24), children: [
        Container(height: 250, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)), child: Padding(padding: const EdgeInsets.all(12), child: _carImage())),
        const SizedBox(height: 22),
        Row(children: [
          Expanded(child: Text(car.name, style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w900, color: ink, letterSpacing: -.6))),
          Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: car.isAvailable ? const Color(0xFFEAF6EF) : const Color(0xFFFCECEC), borderRadius: BorderRadius.circular(20)), child: Text(car.isAvailable ? 'Available' : 'Unavailable', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: car.isAvailable ? const Color(0xFF27834D) : Colors.redAccent))),
        ]),
        const SizedBox(height: 8),
        Row(crossAxisAlignment: CrossAxisAlignment.end, children: [Text('£' + car.pricePerDay.toStringAsFixed(0), style: GoogleFonts.inter(fontSize: 25, fontWeight: FontWeight.w900, color: blue)), Padding(padding: const EdgeInsets.only(bottom: 4, left: 4), child: Text('/ day', style: GoogleFonts.inter(fontSize: 12, color: muted)))]),
        const SizedBox(height: 22),
        Text('Vehicle overview', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w800, color: ink)),
        const SizedBox(height: 12),
        GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 2, childAspectRatio: 2.25, crossAxisSpacing: 10, mainAxisSpacing: 10, children: [
          _spec(Icons.category_outlined, 'Body type', car.bodyType),
          _spec(Icons.settings_outlined, 'Transmission', car.transmission),
          _spec(Icons.local_gas_station_outlined, 'Fuel type', car.fuelType),
          _spec(Icons.people_outline_rounded, 'Seats', car.people.toString() + ' people'),
        ]),
        const SizedBox(height: 20),
        Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)), child: Row(children: [
          const Icon(Icons.verified_user_outlined, color: blue, size: 22), const SizedBox(width: 12),
          Expanded(child: Text('A smoother rental experience, from booking to return.', style: GoogleFonts.inter(fontSize: 12, color: muted, height: 1.5))),
        ])),
      ]),
      bottomNavigationBar: SafeArea(minimum: const EdgeInsets.fromLTRB(20, 10, 20, 14), child: Row(children: [
        Expanded(child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Daily rate', style: GoogleFonts.inter(fontSize: 10, color: muted)), Text('£' + car.pricePerDay.toStringAsFixed(0), style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w900, color: ink))])),
        Expanded(flex: 2, child: ElevatedButton(
          onPressed: car.isAvailable ? () => Navigator.push(context, MaterialPageRoute(builder: (_) => BookingPage(car: car))) : null,
          style: ElevatedButton.styleFrom(backgroundColor: ink, foregroundColor: Colors.white, disabledBackgroundColor: const Color(0xFFD5D8DE), padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
          child: Text(car.isAvailable ? 'Book this car' : 'Currently unavailable', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w800)),
        )),
      ])),
    );
  }

  Widget _spec(IconData icon, String label, String value) => Container(
    padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
    child: Row(children: [
      Icon(icon, color: const Color(0xFF2D65F2), size: 19), const SizedBox(width: 9),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
        Text(label, style: GoogleFonts.inter(fontSize: 9, color: const Color(0xFF858B96))), const SizedBox(height: 3),
        Text(value.isEmpty ? 'Not specified' : value, maxLines: 1, overflow: TextOverflow.ellipsis, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF17191D))),
      ])),
    ]),
  );
}
