import 'package:flutter/material.dart';
import 'dart:async'; // For Timer



class GasCylinderApp extends StatelessWidget {
  const GasCylinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gas Cylinder Tracker',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        fontFamily: 'Inter', // Using Inter font as per instructions
      ),
      home: const GasCylinderScreen(),
    );
  }
}

class GasCylinderScreen extends StatefulWidget {
  const GasCylinderScreen({super.key});

  @override
  State<GasCylinderScreen> createState() => _GasCylinderScreenState();
}

class _GasCylinderScreenState extends State<GasCylinderScreen> {
  // Total days a full cylinder is expected to last
  final int _expectedDaysFull = 30; // Example: A cylinder lasts 30 days

  // Date when the cylinder was last refilled/full
  DateTime _lastFillDate = DateTime.now();

  // Timer to update the gas level periodically
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Start a timer to update the UI every second to simulate usage
    // In a real app, you might update less frequently (e.g., hourly, or on app open)
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        // Recalculate gas level based on elapsed time
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancel the timer when the widget is disposed
    super.dispose();
  }

  // Function to calculate the current gas fill percentage
  double _getGasFillPercentage() {
    final Duration elapsed = DateTime.now().difference(_lastFillDate);
    final double daysPassed = elapsed.inSeconds / (24 * 3600); // Convert seconds to days for simulation
    // In a real app, you'd just use elapsed.inDays for daily decrease

    double percentage = 1.0 - (daysPassed / _expectedDaysFull);
    return percentage.clamp(0.0, 1.0); // Ensure percentage stays between 0 and 1
  }

  // Function to calculate remaining days
  int _getRemainingDays() {
    final Duration elapsed = DateTime.now().difference(_lastFillDate);
    final double daysPassed = elapsed.inSeconds / (24 * 3600); // Convert seconds to days for simulation
    // In a real app, you'd just use elapsed.inDays for daily decrease

    int remaining = (_expectedDaysFull - daysPassed).ceil();
    return remaining.clamp(0, _expectedDaysFull); // Ensure remaining days are not negative
  }

  // Function to simulate refilling the cylinder
  void _refillCylinder() {
    setState(() {
      _lastFillDate = DateTime.now(); // Reset fill date to now
    });
    _showMessage('Cylinder Refilled!', Colors.green);
  }

  // Function to show a simple message
  void _showMessage(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double gasFill = _getGasFillPercentage();
    final int remainingDays = _getRemainingDays();

    // Define cylinder dimensions
    const double cylinderWidth = 150.0;
    const double cylinderHeight = 250.0;
    const double capHeight = 30.0; // Height of the cylinder cap
    const double baseHeight = 20.0; // Height of the cylinder base

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Gas Cylinder'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 0,
      ),
      body: Container(
        // Background for the entire screen
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal, Colors.tealAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Remaining Days Text
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                margin: const EdgeInsets.only(bottom: 30),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Text(
                  remainingDays > 0
                      ? 'Gas Remaining: $remainingDays Days'
                      : 'Gas Empty! Please Order.',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: remainingDays > 5 ? Colors.teal.shade800 : Colors.red.shade700,
                  ),
                ),
              ),

              // Gas Cylinder Visual
              Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  // Cylinder Body (Outline)
                  Container(
                    width: cylinderWidth,
                    height: cylinderHeight,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300, // Cylinder body color
                      borderRadius: BorderRadius.vertical(
                        top: Radius.elliptical(cylinderWidth / 2, 15),
                        bottom: Radius.elliptical(cylinderWidth / 2, 10),
                      ),
                      border: Border.all(color: Colors.grey.shade700, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          spreadRadius: 3,
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                  ),
                  // Gas Fill Level
                  Container(
                    width: cylinderWidth - 6, // Slightly smaller to fit inside border
                    height: (cylinderHeight - capHeight - baseHeight) * gasFill,
                    decoration: BoxDecoration(
                      color: Colors.lightBlue.shade300, // Gas color
                      gradient: LinearGradient(
                        colors: [Colors.lightBlue.shade300, Colors.lightBlue.shade700],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.elliptical(cylinderWidth / 2 - 3, 10),
                        top: gasFill > 0.95 // Make top rounded only if nearly full
                            ? Radius.elliptical(cylinderWidth / 2 - 3, 15)
                            : Radius.zero,
                      ),
                    ),
                  ),
                  // Cylinder Cap
                  Positioned(
                    top: 0,
                    child: Container(
                      width: cylinderWidth,
                      height: capHeight,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade600,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.elliptical(cylinderWidth / 2, 15),
                        ),
                        border: Border.all(color: Colors.grey.shade700, width: 3),
                      ),
                    ),
                  ),
                  // Cylinder Base
                  Positioned(
                    bottom: 0,
                    child: Container(
                      width: cylinderWidth + 10, // Slightly wider base
                      height: baseHeight,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade500,
                        borderRadius: BorderRadius.vertical(
                          bottom: Radius.elliptical((cylinderWidth + 10) / 2, 10),
                        ),
                        border: Border.all(color: Colors.grey.shade700, width: 3),
                      ),
                    ),
                  ),
                  // Gas Level Indicator Line (Optional, for visual clarity)
                  Positioned(
                    bottom: (cylinderHeight - capHeight - baseHeight) * gasFill + baseHeight,
                    child: Container(
                      width: cylinderWidth - 10,
                      height: 2,
                      color: Colors.white.withOpacity(0.7),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 50),

              // Refill Button
              ElevatedButton.icon(

                onPressed: _refillCylinder,
                icon: const Icon(Icons.local_gas_station_rounded, size: 28),
                label: const Text(
                  'Refill Cylinder',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.teal.shade700, // Button color
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 8,
                  shadowColor: Colors.teal.shade900,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}