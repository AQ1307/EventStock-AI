
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AddBookingScreen extends StatefulWidget {
  const AddBookingScreen({super.key});

  @override
  State<AddBookingScreen> createState() => _AddBookingScreenState();
}

class _AddBookingScreenState extends State<AddBookingScreen> {
  final _formKey = GlobalKey<FormState>();

  final eventController = TextEditingController();
  final customerController = TextEditingController();
  final dateController = TextEditingController();
  final guestsController = TextEditingController();

  DateTime? selectedDate;

  static const navy = Color(0xFF142B4A);
  static const blue = Color(0xFF2463D3);
  static const background = Color(0xFFF1F2FC);

  @override
  void dispose() {
    eventController.dispose();
    customerController.dispose();
    dateController.dispose();
    guestsController.dispose();
    super.dispose();
  }

  Future<void> pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime(2027, 1, 9),
      firstDate: DateTime(2026),
      lastDate: DateTime(2035),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
        dateController.text = DateFormat('d MMM yyyy').format(date);
      });
    }
  }

  Widget buildField({
    required String label,
    required TextEditingController controller,
    String? hint,
    bool readOnly = false,
    VoidCallback? onTap,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: Color(0xFF26364A),
          ),
        ),
        const SizedBox(height: 5),
        SizedBox(
          height: 39,
          child: TextFormField(
            controller: controller,
            readOnly: readOnly,
            onTap: onTap,
            keyboardType: keyboardType,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Required';
              }
              return null;
            },
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: navy,
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                fontSize: 11,
                color: Color(0xFF26364A),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 9,
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(11),
                borderSide: const BorderSide(
                  color: Color(0xFFE5E7EB),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(11),
                borderSide: const BorderSide(
                  color: Color(0xFFE5E7EB),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(11),
                borderSide: const BorderSide(
                  color: Color(0xFF1595D3),
                  width: 2,
                ),
              ),
              errorStyle: const TextStyle(fontSize: 9),
            ),
          ),
        ),
      ],
    );
  }

  void saveBooking() {
    if (_formKey.currentState!.validate()) {
      final newBooking = {
        'event': eventController.text.trim(),
        'customer': customerController.text.trim(),
        'date': dateController.text.trim(),
        'guests': '${guestsController.text.trim()} guests',
        'status': 'Pending',
      };

      Navigator.pop(context, newBooking);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 50,
        title: const Text(
          'Add Booking',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(9, 10, 9, 15),
                child: Column(
                  children: [
                    buildField(
                      label: 'Event name',
                      controller: eventController,
                      hint: 'Enter event name',
                    ),

                    const SizedBox(height: 13),

                    buildField(
                      label: 'Client',
                      controller: customerController,
                      hint: 'Client name or phone',
                    ),

                    const SizedBox(height: 15),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: buildField(
                            label: 'Event Date',
                            controller: dateController,
                            hint: 'Select date',
                            readOnly: true,
                            onTap: pickDate,
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: buildField(
                            label: 'Guest',
                            controller: guestsController,
                            hint: 'Number',
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            Container(
              padding: const EdgeInsets.fromLTRB(10, 9, 10, 9),
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 34,
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: blue,
                          side: const BorderSide(color: blue),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9),
                          ),
                        ),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(fontSize: 11),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 7),

                  Expanded(
                    child: SizedBox(
                      height: 34,
                      child: ElevatedButton(
                        onPressed: saveBooking,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: blue,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9),
                          ),
                        ),
                        child: const Text(
                          'Save Item',
                          style: TextStyle(fontSize: 11),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
