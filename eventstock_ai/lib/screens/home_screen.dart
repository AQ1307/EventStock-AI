import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'booking_screen.dart';

class AppColors {
  static const navy = Color(0xFF172849);
  static const blue = Color(0xFF2563CF);
  static const linkBlue = Color(0xFF1D56B8);
  static const tint = Color(0xFFE6EEFB);
  static const background = Color(0xFFF2F5FC);
  static const border = Color(0xFFDFE5F1);
  static const grey = Color(0xFF52617F);
  static const lightText = Color(0xFFB9C7E6);
  static const red = Color(0xFFB3261E);
  static const darkRed = Color(0xFF8F1D17);
  static const redTint = Color(0xFFFDEEEC);
  static const redBorder = Color(0xFFF3CBC7);
}

TextStyle _text(double size,
        [FontWeight weight = FontWeight.w500, Color color = AppColors.navy]) =>
    GoogleFonts.plusJakartaSans(
        fontSize: size, fontWeight: weight, color: color, height: 1.25);

/// Holds the bottom navigation and switches between tabs.

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  static const _titles = [
    'Home',
    'Inventory',
    'Bookings',
    'Forecast',
    'Profile'
  ];

  void _goTo(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: IndexedStack(
          index: _index,
          children: [
            DashboardScreen(onNavigate: _goTo),
            Center(child: Text(_titles[1], style: _text(22))),
            const BookingsScreen(),
            Center(child: Text(_titles[3], style: _text(22))),
            Center(child: Text(_titles[4], style: _text(22))),
          ],
        ),
        bottomNavigationBar: BottomNav(
          current: _index,
          onTap: _goTo,
        ),
      ),
    );
  }
}


class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.onNavigate});

  final ValueChanged<int> onNavigate;

  // Sample data: replace with values from your backend or database.
  static const totalItems = 48;
  static const lowItems = 3;
  static const upcomingBookings = 5;
  static const eventsThisWeek = 2;

  void _message(BuildContext context, String text) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;

    return SingleChildScrollView(
      child: Stack(
        children: [
          // Navy header behind the first card
          Container(
            height: top + 158,
            decoration: const BoxDecoration(
              color: AppColors.navy,
              borderRadius:
                  BorderRadius.vertical(bottom: Radius.circular(32)),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20, top + 30, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _header(),
                const SizedBox(height: 26),
                _totalCard(),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: StatCard(
                        icon: Icons.calendar_today_outlined,
                        value: upcomingBookings,
                        label: 'Upcoming bookings',
                        onTap: () => onNavigate(2),
                      ),
                    ),
                    const SizedBox(width: 13),
                    Expanded(
                      child: StatCard(
                        icon: Icons.star_outline_rounded,
                        value: eventsThisWeek,
                        label: 'Events this week',
                        onTap: () => onNavigate(2),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 13),
                _lowStockAlert(),
                const SizedBox(height: 22),
                Text('Quick actions', style: _text(15.5, FontWeight.w800)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton(
                        onPressed: () => _message(context, 'Add booking'),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.blue,
                          minimumSize: const Size.fromHeight(52),
                          elevation: 4,
                          shadowColor: AppColors.blue,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                        ),
                        child: Text('+ Add booking',
                            style: _text(14, FontWeight.w700, Colors.white)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => _message(context, 'Add item'),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                          minimumSize: const Size.fromHeight(52),
                          side: const BorderSide(color: AppColors.linkBlue),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                        ),
                        child: Text('+ Add item',
                            style: _text(
                                14, FontWeight.w700, AppColors.linkBlue)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _forecastCard(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Welcome back, Store Manager',
                  style: _text(13, FontWeight.w500, AppColors.lightText)),
              const SizedBox(height: 4),
              Text('Dashboard',
                  style: _text(28, FontWeight.w800, Colors.white)),
            ],
          ),
        ),
        GestureDetector(
          onTap: () => onNavigate(4),
          child: Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.blue,
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF5C8BE0), width: 2),
            ),
            child:
                Text('A', style: _text(17, FontWeight.w800, Colors.white)),
          ),
        ),
      ],
    );
  }

  Widget _totalCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
              color: Color(0x1A172849),
              blurRadius: 20,
              offset: Offset(0, 8)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Total items',
              style: _text(13, FontWeight.w600, AppColors.grey)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('$totalItems', style: _text(40, FontWeight.w800)),
              InkWell(
                onTap: () => onNavigate(1),
                child: Text('View inventory →',
                    style: _text(13, FontWeight.w700, AppColors.linkBlue)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Stock level bar
          Row(
            children: [
              Expanded(
                  flex: totalItems - lowItems, child: _bar(AppColors.blue)),
              const SizedBox(width: 3),
              Expanded(flex: lowItems, child: _bar(AppColors.red)),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _legend(AppColors.blue, '${totalItems - lowItems} well stocked'),
              const SizedBox(width: 16),
              _legend(AppColors.red, '$lowItems low'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _bar(Color color) => Container(
        height: 8,
        decoration: BoxDecoration(
            color: color, borderRadius: BorderRadius.circular(4)),
      );

  Widget _legend(Color color, String label) => Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(label, style: _text(12, FontWeight.w600, AppColors.grey)),
        ],
      );

  Widget _lowStockAlert() {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 12, 12, 12),
      decoration: BoxDecoration(
        color: AppColors.redTint,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.redBorder),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning_amber_rounded,
              color: AppColors.red, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$lowItems items low on stock',
                    style: _text(14, FontWeight.w700, AppColors.darkRed)),
                Text('Restock before your next booking',
                    style: _text(
                        11.5, FontWeight.w500, const Color(0xFF7A3B37))),
              ],
            ),
          ),
          const SizedBox(width: 8),
          FilledButton(
            onPressed: () => onNavigate(1),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.red,
              minimumSize: const Size(78, 44),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            child: Text('Review',
                style: _text(13, FontWeight.w700, Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _forecastCard() {
    return OutlinedCard(
      onTap: () => onNavigate(3),
      child: Row(
        children: [
          const IconBox(icon: Icons.trending_up_rounded, size: 40),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Demand forecast', style: _text(14, FontWeight.w700)),
                Text('Plan stock for upcoming events',
                    style: _text(12, FontWeight.w500, AppColors.grey)),
              ],
            ),
          ),
          Text('→', style: _text(18, FontWeight.w600, AppColors.linkBlue)),
        ],
      ),
    );
  }
}

/// White card with a thin border and tap ripple.
class OutlinedCard extends StatelessWidget {
  const OutlinedCard({super.key, required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: const EdgeInsets.all(16), child: child),
      ),
    );
  }
}

class IconBox extends StatelessWidget {
  const IconBox({super.key, required this.icon, this.size = 36});

  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
          color: AppColors.tint, borderRadius: BorderRadius.circular(10)),
      child: Icon(icon, color: AppColors.blue, size: 20),
    );
  }
}

class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    this.onTap,
  });

  final IconData icon;
  final int value;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconBox(icon: icon),
              Text('$value', style: _text(28, FontWeight.w800)),
            ],
          ),
          const SizedBox(height: 11),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(label,
                style: _text(13, FontWeight.w600, AppColors.grey)),
          ),
        ],
      ),
    );
  }
}

class BottomNav extends StatelessWidget {
  const BottomNav({super.key, required this.current, required this.onTap});

  final int current;
  final ValueChanged<int> onTap;

  static const _items = [
    (Icons.home_outlined, 'Home'),
    (Icons.inventory_2_outlined, 'Inventory'),
    (Icons.calendar_today_outlined, 'Bookings'),
    (Icons.trending_up_rounded, 'Forecast'),
    (Icons.person_outline_rounded, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 10),
          child: Row(
            children: [
              for (var i = 0; i < _items.length; i++)
                Expanded(child: _item(i)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _item(int i) {
    final selected = i == current;
    final color = selected ? AppColors.linkBlue : AppColors.grey;
    final (icon, label) = _items[i];

    return InkWell(
      onTap: () => onTap(i),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 28,
            decoration: BoxDecoration(
              color: selected ? AppColors.tint : Colors.transparent,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, size: 20, color: color),
          ),
          const SizedBox(height: 4),
          Text(label,
              style: _text(
                  11, selected ? FontWeight.w700 : FontWeight.w600, color)),
        ],
      ),
    );
  }
}