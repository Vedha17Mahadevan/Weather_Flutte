import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WeatherHomePage(),
    );
  }
}

class WeatherHomePage extends StatelessWidget {
  const WeatherHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E3C72),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              const Text(
                "Kochi",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                "Monday, 31 Dec",
                style: TextStyle(color: Colors.white70),
              ),

              const SizedBox(height: 30),

              // Current Weather Card
              Center(
                child: Column(
                  children: const [
                    Icon(
                      Icons.wb_sunny,
                      size: 80,
                      color: Colors.yellow,
                    ),
                    SizedBox(height: 10),
                    Text(
                      "32°",
                      style: TextStyle(
                        fontSize: 64,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Sunny",
                      style: TextStyle(color: Colors.white70, fontSize: 18),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Forecast
              const Text(
                "Next Days",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                height: 120,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    ForecastCard(day: "Tue", icon: Icons.cloud, temp: "30°"),
                    ForecastCard(
                        day: "Wed", icon: Icons.wb_cloudy, temp: "28°"),
                    ForecastCard(
                        day: "Thu", icon: Icons.beach_access, temp: "27°"),
                    ForecastCard(day: "Fri", icon: Icons.wb_sunny, temp: "31°"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- FORECAST CARD ----------------

class ForecastCard extends StatelessWidget {
  final String day;
  final IconData icon;
  final String temp;

  const ForecastCard({
    super.key,
    required this.day,
    required this.icon,
    required this.temp,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(day, style: const TextStyle(color: Colors.white)),
          const SizedBox(height: 8),
          Icon(icon, color: Colors.white),
          const SizedBox(height: 8),
          Text(temp, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
