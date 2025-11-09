import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  Map<String, dynamic>? weatherData;

  Future<void> fetchWeather() async {
    final url = Uri.parse(
      'https://api.open-meteo.com/v1/forecast?latitude=34.0151&longitude=71.5249&current_weather=true',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      setState(() {
        weatherData = data['current_weather'];
      });
    } else {
      print('Error: ${response.statusCode}');
    }
  }

  @override
  void initState() {
    super.initState();
    fetchWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🌤️ Real Weather API Example'),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Center(
        child: weatherData == null
            ? const CircularProgressIndicator()
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.cloud, size: 80, color: Colors.blue),
                  const SizedBox(height: 20),
                  Text(
                    'Temperature: ${weatherData!['temperature']}°C',
                    style: const TextStyle(fontSize: 22),
                  ),
                  Text(
                    'Wind Speed: ${weatherData!['windspeed']} km/h',
                    style: const TextStyle(fontSize: 22),
                  ),
                  Text(
                    'Weather Code: ${weatherData!['weathercode']}',
                    style: const TextStyle(fontSize: 22),
                  ),
                ],
              ),
      ),
    );
  }
}
