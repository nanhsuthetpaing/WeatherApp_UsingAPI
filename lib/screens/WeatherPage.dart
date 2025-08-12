import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'AppDrawer.dart';

class WeatherPage extends StatefulWidget {
  final String title;
  const WeatherPage({super.key, required this.title});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> with TickerProviderStateMixin {
  late TabController _tabController;
  String fullName = "User";

  String apiKey = 'ea7d30794830bc7e64a4de43491738e7';
  double latitude = 0.0;
  double longitude = 0.0;

  String city = "Fetching...";
  String weatherMain = '';
  double temp = 0;
  double tempMin = 0;
  double tempMax = 0;
  int aqi = 0;
  double co = 0;
  double o3 = 0;
  double pm25 = 0;

  String unit = 'metric';
  String unitSymbol = '°C';

  String currentTime = '';
  Timer? timer;
  String formattedDate = DateFormat('MMMM d, y').format(DateTime.now());

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    startClock();
    setLocationPermission();
    loadUserName();
  }

  Future<void> loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      fullName = prefs.getString('fullName') ?? "User";
    });
  }

  void startClock() {
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      final now = DateTime.now();
      setState(() {
        currentTime = DateFormat('HH:mm:ss').format(now);
      });
    });
  }

  Future<void> setLocationPermission() async {
    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) return;

    Position position = await Geolocator.getCurrentPosition();
    setState(() {
      latitude = position.latitude;
      longitude = position.longitude;
    });

    await _fetchWeatherData();
    await _fetchAirPollution();
  }

  Future<void> _fetchWeatherData() async {
    final url =
        'https://api.openweathermap.org/data/2.5/weather?lat=$latitude&lon=$longitude&appid=$apiKey&units=$unit';

    final response = await http.get(Uri.parse(url));
    final data = json.decode(response.body);

    setState(() {
      city = data['name'];
      weatherMain = data['weather'][0]['main'];
      temp = data['main']['temp'];
      tempMin = data['main']['temp_min'];
      tempMax = data['main']['temp_max'];
    });
  }

  Future<void> _fetchAirPollution() async {
    final url =
        'https://api.openweathermap.org/data/2.5/air_pollution?lat=$latitude&lon=$longitude&appid=$apiKey';

    final response = await http.get(Uri.parse(url));
    final data = json.decode(response.body);

    setState(() {
      aqi = data['list'][0]['main']['aqi'];
      co = data['list'][0]['components']['co'];
      o3 = data['list'][0]['components']['o3'];
      pm25 = data['list'][0]['components']['pm2_5'];
    });
  }

  void _changeUnit(String selectedUnit) {
    setState(() {
      unit = selectedUnit;
      unitSymbol = unit == 'metric' ? '°C' : '°F';
    });
    _fetchWeatherData();
  }

  Color getAqiColor(int aqi) {
    switch (aqi) {
      case 1: return Colors.green;
      case 2: return Colors.yellow;
      case 3: return Colors.orange;
      case 4: return Colors.red;
      case 5: return Colors.purple;
      default: return Colors.grey;
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Weather"),
          actions: _tabController.index == 0
              ? [
            PopupMenuButton<String>(
              icon: Icon(Icons.more_vert),
              onSelected: _changeUnit,
              itemBuilder: (context) => [
                PopupMenuItem(value: 'metric', child: Text("Celsius °C")),
                PopupMenuItem(value: 'imperial', child: Text("Fahrenheit °F")),
              ],
            ),
          ]
              : [],
          bottom: TabBar(
            controller: _tabController,
            tabs: [
              Tab(icon: Icon(Icons.cloud), text: "Current Weather"),
              Tab(icon: Icon(Icons.air), text: "Air Pollution"),
            ],
          ),
        ),
        drawer: AppDrawer(fullName: fullName),
        body: TabBarView(
          controller: _tabController,
          children: [
            buildCurrentWeather(),
            buildAirPollution(),
          ],
        ),
      ),
    );
  }

  Widget buildCurrentWeather() {
    return Container(
      decoration: gradientBackground(),
      padding: EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "$city, Thailand",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            formattedDate,
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 5),
          Text(
            currentTime,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 30),
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.6),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      getWeatherIcon(weatherMain),
                      width: 100,
                      height: 100,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "${temp.toStringAsFixed(2)}$unitSymbol",
                            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 8),
                          Text(
                            weatherMain,
                            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/icons/high_temperature.png', width: 20, height: 20),
                    SizedBox(width: 6),
                    Text(
                      "Max: ${tempMax.toStringAsFixed(2)}$unitSymbol",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(width: 12),
                    Image.asset('assets/icons/low_temperature.png', width: 20, height: 20),
                    SizedBox(width: 6),
                    Text(
                      "Min: ${tempMin.toStringAsFixed(2)}$unitSymbol",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildAirPollution() {
    return Container(
      decoration: gradientBackground(),
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            "$city, Thailand",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(formattedDate, style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text(currentTime, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 20),
          _pollutionTile("AQI", aqi.toString(), getAqiColor(aqi)),
          _pollutionTile("CO", co.toStringAsFixed(2), Colors.green),
          _pollutionTile("O₃", o3.toStringAsFixed(2), Colors.green),
          _pollutionTile("PM 2.5", pm25.toStringAsFixed(2), pm25 > 50 ? Colors.red : Colors.green),
        ],
      ),
    );
  }

  Widget _pollutionTile(String label, String value, Color color) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      width: double.infinity,
      child: Text(
        "$label: $value",
        style: TextStyle(fontSize: 18, color: Colors.white),
      ),
    );
  }

  BoxDecoration gradientBackground() {
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFADD8E6), Color(0xFFD8BFD8)],
      ),
    );
  }

  String getWeatherIcon(String weather) {
    switch (weather.toLowerCase()) {
      case 'clouds':
        return 'assets/icons/cloud.png';
      case 'clear':
        return 'assets/icons/sun.png';
      case 'rain':
      case 'drizzle':
      case 'thunderstorm':
        return 'assets/icons/raining.png';
      case 'mist':
      case 'fog':
      case 'haze':
        return 'assets/icons/mist.png';
      case 'night':
        return 'assets/icons/night.png';
      default:
        return 'assets/icons/cloud.png';
    }
  }
}
