import 'dart:math';
import 'package:flutter/material.dart';
import 'package:marriagehallbooking/Presentation/Payment/paymentscreen.dart';
import 'package:marriagehallbooking/Utils/CustomButton.dart';
import 'package:table_calendar/table_calendar.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime? _startDate;
  DateTime? _endDate;
  String? _selectedSlot;
  int _selectedPrice = 0;

  final Map<String, int> slotPrices = {
    "Morning": 200,
    "Afternoon": 250,
    "Whole Day": 400,
  };

  Map<DateTime, String> _availabilityMap = {};

  /// ✅ Calculate number of selected days safely
  int _getSelectedDaysCount() {
    if (_startDate == null) return 0;
    if (_endDate == null) return 1;
    return _endDate!.difference(_startDate!).inDays + 1;
  }

  /// ✅ Generate random availability safely (simulate API)
  // void _generateAvailability() {
  //   _availabilityMap.clear();

  //   if (_startDate != null) {
  //     // If no end date, use start date as end date (single day)
  //     DateTime endDate = _endDate ?? _startDate!;
  //     DateTime current = _startDate!;
  //     Random random = Random();

  //     while (!current.isAfter(endDate)) {
  //       bool isAvailable = random.nextBool();
  //       _availabilityMap[current] =
  //           isAvailable ? "Available" : "Filled (Booked)";
  //       current = current.add(const Duration(days: 1));
  //     }
  //   }
  // }

  void _generateAvailability() {
    if (_startDate != null) {
      bool isAvailable = Random().nextBool();

      // Create a new entry for that one day
      _availabilityMap = {
        _startDate!: isAvailable ? "Available" : "Filled (Booked)",
      };
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Date"),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              /// Calendar
              TableCalendar(
                focusedDay: _startDate ?? DateTime.now(),
                firstDay: DateTime.utc(2020),
                lastDay: DateTime.utc(2030),

                // ❌ Remove range selection
                //rangeSelectionMode: RangeSelectionMode.toggledOff,

                // ✅ Handle single day selection
                selectedDayPredicate: (day) {
                  return isSameDay(_startDate, day);
                },

                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _startDate = selectedDay;
                    _endDate = _startDate; // no end date for single selection
                    _generateAvailability(); // generate for one day only
                    _selectedSlot = null;
                    _selectedPrice = 0;
                  });
                },

                calendarStyle: const CalendarStyle(
                  selectedDecoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                  todayDecoration: BoxDecoration(
                    color: Colors.lightGreen,
                    shape: BoxShape.circle,
                  ),
                  selectedTextStyle: TextStyle(color: Colors.white),
                ),
              ),

              SizedBox(height: size.height * 0.02),

              /// Check-in & Check-out
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _dateBox("Check-in", _startDate),
                  // const Icon(Icons.arrow_forward),
                  _dateBox("Check-out", _endDate),
                ],
              ),

              SizedBox(height: size.height * 0.02),

              /// Availability
              if (_availabilityMap.isNotEmpty)
                Container(
                  height: size.height * 0.3,
                  child: ListView(
                    children: _availabilityMap.entries.map((entry) {
                      bool isAvailable = entry.value == "Available";
                      return Card(
                        color: isAvailable ? Colors.green[50] : Colors.red[50],
                        child: ListTile(
                          title: Text(
                            "${entry.key.day}/${entry.key.month}/${entry.key.year}",
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            entry.value,
                            style: TextStyle(
                              color: isAvailable ? Colors.green : Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          trailing: Icon(
                            isAvailable ? Icons.check_circle : Icons.cancel,
                            color: isAvailable ? Colors.green : Colors.red,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

              SizedBox(height: size.height * 0.02),

              /// Selected Slot & Price
              if (_selectedSlot != null)
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.green),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Selected: $_selectedSlot",
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.green),
                      ),
                      Text(
                        "₹$_selectedPrice",
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.green),
                      ),
                    ],
                  ),
                ),

              SizedBox(height: size.height * 0.03),

              /// Check Availability button
              Custombutton(
                text: "Check Availability",
                color: Colors.green,
                height: size.height * 0.06,
                fontsize: 18,
                fontweight: FontWeight.w500,
                onTap: () {
                  if (_startDate != null) {
                    _showAvailabilityBottomSheet(context);
                  } else {
                    _showSnack("Please select a date first");
                  }
                },
              ),

              SizedBox(height: size.height * 0.03),

              /// Continue button
              Custombutton(
                text: "Continue",
                color: Colors.green,
                height: size.height * 0.06,
                fontsize: 18,
                fontweight: FontWeight.w500,
                onTap: () {
                  if (_startDate == null || _endDate == null) {
                    _showSnack("Please select date range first");
                  } else if (_selectedSlot == null) {
                    _showSnack("Please select a slot");
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PaymentScreen(
                          checkInDate: _startDate!,
                          checkOutDate: _endDate!,
                          slot: _selectedSlot!,
                          totalPrice: _selectedPrice,
                        ),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ✅ Slot selection bottom sheet
  void _showAvailabilityBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Select Slot & View Price",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  ...slotPrices.keys.map((slot) {
                    int days = _getSelectedDaysCount();
                    int pricePerDay = slotPrices[slot]!;
                    int total = pricePerDay * days;

                    return ListTile(
                      title: Text(slot),
                      subtitle:
                          Text("₹$pricePerDay per day × $days days = ₹$total"),
                      trailing: Icon(
                        _selectedSlot == slot
                            ? Icons.check_circle
                            : Icons.circle_outlined,
                        color:
                            _selectedSlot == slot ? Colors.green : Colors.grey,
                      ),
                      onTap: () {
                        setModalState(() {
                          _selectedSlot = slot;
                          _selectedPrice = total;
                        });
                        setState(() {
                          _selectedSlot = slot;
                          _selectedPrice = total;
                        });
                      },
                    );
                  }),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text(
                      "Confirm Selection",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  /// ✅ Helper: date box UI
  Widget _dateBox(String label, DateTime? date) {
    return Column(
      children: [
        Text(label),
        Text(
          date == null ? "--" : "${date.day}/${date.month}/${date.year}",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  /// ✅ Show message safely
  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
      backgroundColor: Colors.redAccent,
    ));
  }
}
