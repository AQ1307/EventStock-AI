
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'add_booking.dart';

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  final TextEditingController searchController = TextEditingController();

  final Color navy = const Color(0xFF142B4A);
  final Color background = const Color(0xFFF1F4FC);
  final Color blue = const Color(0xFF2463D3);

  static const String storageKey = 'saved_bookings';

  List<Map<String, String>> bookings = [];

  bool isLoading = true;

  final List<Map<String, String>> sampleBookings = [
    {
      'event': 'Wedding event',
      'customer': 'Sara Malik',
      'date': '12 Jan 2027',
      'guests': '350 guests',
      'status': 'Confirmed',
    },
    {
      'event': 'Mehndi night',
      'customer': 'Ahmed Khan',
      'date': '09 Jan 2027',
      'guests': '220 Guests',
      'status': 'Pending',
    },
    {
      'event': 'Birthday party',
      'customer': 'Ali Raza',
      'date': '15 Jan 2027',
      'guests': '80 Guests',
      'status': 'Confirmed',
    },
    {
      'event': 'Engagement',
      'customer': 'Hina Ahmed',
      'date': '20 Jan 2027',
      'guests': '100 Guests',
      'status': 'Canceled',
    },
  ];

  @override
  void initState() {
    super.initState();
    loadBookings();
  }

  // Load saved bookings
  Future<void> loadBookings() async {
    final prefs = await SharedPreferences.getInstance();

    final savedData = prefs.getString(storageKey);

    if (savedData != null) {
      final List<dynamic> decodedData = jsonDecode(savedData);

      bookings = decodedData.map((item) {
        return Map<String, String>.from(item);
      }).toList();
    } else {
      bookings = List.from(sampleBookings);
      await saveBookings();
    }

    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  // Save bookings in local storage
  Future<void> saveBookings() async {
    final prefs = await SharedPreferences.getInstance();

    final String encodedData = jsonEncode(bookings);

    await prefs.setString(storageKey, encodedData);
  }

  List<Map<String, String>> get filteredBookings {
    String query = searchController.text.toLowerCase();

    return bookings.where((booking) {
      return booking['event']!.toLowerCase().contains(query) ||
          booking['customer']!.toLowerCase().contains(query);
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  // Header
                  Container(
                    height: 62,
                    color: navy,
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Bookings',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        // Add Booking Button
                        GestureDetector(
                          onTap: () async {
                            final newBooking =
                                await Navigator.push<Map<String, String>>(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const AddBookingScreen(),
                              ),
                            );

                            if (newBooking != null) {
                              setState(() {
                                bookings.add(newBooking);
                              });

                              await saveBookings();
                            }
                          },
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: blue,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 27,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Search and bookings
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          // Search Bar
                          Padding(
                            padding: const EdgeInsets.fromLTRB(11, 16, 11, 18),
                            child: SizedBox(
                              height: 38,
                              child: TextField(
                                controller: searchController,
                                onChanged: (value) {
                                  setState(() {});
                                },
                                decoration: InputDecoration(
                                  hintText: 'Search bookings',
                                  hintStyle: const TextStyle(
                                    fontSize: 13,
                                    color: Color(0xFF64748B),
                                  ),
                                  prefixIcon: const Icon(
                                    Icons.search,
                                    size: 18,
                                    color: Colors.grey,
                                  ),
                                  filled: true,
                                  fillColor: Colors.white,
                                  contentPadding: EdgeInsets.zero,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                      color: Color(0xFFE4E9F2),
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                      color: Color(0xFFE4E9F2),
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(color: blue),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // All Filter
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 22,
                              bottom: 14,
                            ),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 7,
                                ),
                                decoration: BoxDecoration(
                                  color: blue,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Text(
                                  'All',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // Booking Cards
                          ...filteredBookings.map((booking) {
                            return BookingCard(booking: booking);
                          }),

                          // Empty Search Result
                          if (filteredBookings.isEmpty)
                            const Padding(
                              padding: EdgeInsets.all(30),
                              child: Text(
                                'No bookings found',
                                style: TextStyle(
                                  color: Color(0xFF64748B),
                                  fontSize: 14,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

// Booking Card Widget
class BookingCard extends StatelessWidget {
  final Map<String, String> booking;

  const BookingCard({
    super.key,
    required this.booking,
  });

  @override
  Widget build(BuildContext context) {
    String status = booking['status']!;

    Color statusColor;
    Color statusBackground;

    if (status == 'Confirmed') {
      statusColor = const Color(0xFF16834A);
      statusBackground = const Color(0xFFE5F5EB);
    } else if (status == 'Pending') {
      statusColor = const Color(0xFFA66A00);
      statusBackground = const Color(0xFFFFF2D9);
    } else {
      statusColor = const Color(0xFFC03939);
      statusBackground = const Color(0xFFFDEAEA);
    }

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      padding: const EdgeInsets.symmetric(
        horizontal: 7,
        vertical: 9,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFE4E9F2),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  booking['event']!,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF263746),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${booking['customer']} · ${booking['date']}',
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF64748B),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  booking['guests']!,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 11,
              vertical: 5,
            ),
            decoration: BoxDecoration(
              color: statusBackground,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: statusColor,
                fontSize: 9,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
