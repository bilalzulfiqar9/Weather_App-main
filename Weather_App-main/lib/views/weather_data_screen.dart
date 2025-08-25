// ignore_for_file: curly_braces_in_flow_flow_control_structures

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:glass_container/glass_container.dart';
import '../Services/5DayForecast.dart';

class WeatherDataScreen extends StatefulWidget {
  final String? city;
  
  const WeatherDataScreen({super.key, this.city});
  
  @override
  State<WeatherDataScreen> createState() => WeatherDataScreenState(city: city);
}

class WeatherDataScreenState extends State<WeatherDataScreen> {
  final String? city;
  int _currentIndex = 0;
  List<Map<String, dynamic>> list = [];
  bool _isLoading = true;
  String _errorMessage = '';
  
  WeatherDataScreenState({this.city});
  
  String getFormattedDate(DateTime dt) {
    return DateFormat('EEEE').format(dt);
  }
  
  Future<void> get5DayForecast() async {
    try {
      setState(() {
        _isLoading = true;
        _errorMessage = '';
      });
      list = await getWeather(city);
    } catch (e) {
      setState(() {
        _errorMessage = 'Failed to load weather data: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    get5DayForecast();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;
    
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color.fromARGB(255, 27, 68, 102),
        title: const Text(
          "Weather App",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        foregroundColor: Colors.black,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(255, 179, 219, 247),
              Colors.blue.shade100,
              Colors.blue.shade200,
              Colors.blue.shade100,
              Colors.blue.shade300
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          )
        ),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _errorMessage.isNotEmpty
                ? Center(child: Padding(
                  padding: EdgeInsets.all(screenWidth * 0.05),
                  child: Text(
                    _errorMessage, 
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: screenWidth * 0.04),
                  ),
                ))
                : list.isEmpty
                    ? Center(
                        child: Text(
                          'No weather data available',
                          style: TextStyle(fontSize: screenWidth * 0.04),
                        ),
                      )
                    : SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Current Weather Card
                            Padding(
                              padding: EdgeInsets.all(screenWidth * 0.03),
                              child: GlassContainer(
                                contHeight: isPortrait ? screenHeight * 0.4 : screenHeight * 0.7,
                                contWidth: double.infinity,
                                shadowColor: Colors.transparent,
                                child: Padding(
                                  padding: EdgeInsets.all(screenWidth * 0.04),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // City Name
                                      Text(
                                        list[5]['city']?.toString() ?? 'Unknown City',
                                        style: TextStyle(
                                          fontSize: screenWidth * 0.08,
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      
                                      // Date
                                      Text(
                                        getFormattedDate(DateTime.parse(list[_currentIndex]['dt_txt'])),
                                        style: TextStyle(fontSize: screenWidth * 0.04),
                                      ),
                                      
                                      SizedBox(height: screenHeight * 0.01),
                                      
                                      // Temperature
                                      Text(
                                        '${list[_currentIndex]["main"]?['temp']?.toString() ?? 'N/A'} °C ',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: screenWidth * 0.07
                                        ),
                                      ),
                                      
                                      SizedBox(height: screenHeight * 0.02),
                                      
                                      // Weather Icon and Details
                                      Expanded(
                                        child: Row(
                                          children: [
                                            // Weather Icon
                                            Image.network(
                                              "https://openweathermap.org/img/wn/${list[_currentIndex]['weather'][0]['icon']}@2x.png",
                                              height: screenWidth * 0.3,
                                              width: screenWidth * 0.3,
                                              errorBuilder: (context, error, stackTrace) => 
                                                Icon(Icons.error, size: screenWidth * 0.2),
                                            ),
                                            
                                            SizedBox(width: screenWidth * 0.03),
                                            
                                            // Weather Details
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                children: [
                                                  Text(
                                                    'Humidity: ${list[_currentIndex]["main"]?['humidity']?.toString() ?? 'N/A'}%',
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: screenWidth * 0.035
                                                    ),
                                                  ),
                                                  Text(
                                                    'Pressure: ${list[_currentIndex]["main"]?['pressure']?.toString() ?? 'N/A'} hPa',
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: screenWidth * 0.035
                                                    ),
                                                  ),
                                                  Text(
                                                    'WindSpeed: ${list[_currentIndex]["wind"]?['speed']?.toString() ?? 'N/A'} m/s',
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: screenWidth * 0.035
                                                    ),
                                                  ),
                                                  Text(
                                                    'Visibility: ${list[_currentIndex]['visibility']?.toString() ?? 'N/A'} m',
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: screenWidth * 0.035
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            
                            SizedBox(height: screenHeight * 0.02),
                            
                            // Forecast Title
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
                              child: Text(
                                "5 Day Forecast",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: screenWidth * 0.06,
                                ),
                              ),
                            ),
                            
                            SizedBox(height: screenHeight * 0.02),
                            
                            // Forecast Grid
                            Container(
                              decoration: BoxDecoration(
                                backgroundBlendMode: BlendMode.lighten,
                                color: Colors.transparent,
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.black.withOpacity(0.8),
                                    Colors.lime.withOpacity(0.6)
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter
                                ),
                              ),
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  // Responsive grid based on screen size
                                  final crossAxisCount = screenWidth > 600 ? 3 : 2;
                                  final childAspectRatio = screenWidth > 600 ? 0.9 : 0.8;
                                  
                                  return GridView.builder(
                                    physics: const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: crossAxisCount,
                                      crossAxisSpacing: screenWidth * 0.02,
                                      mainAxisSpacing: screenWidth * 0.02,
                                      childAspectRatio: childAspectRatio,
                                    ),
                                    itemCount: list.length - 2,
                                    padding: EdgeInsets.all(screenWidth * 0.03),
                                    itemBuilder: (context, index) {
                                      return InkWell(
                                        onTap: () {
                                          setState(() {
                                            _currentIndex = index;
                                          });
                                        },
                                        child: GlassContainer(
                                          shadowColor: Colors.transparent,
                                          child: Padding(
                                            padding: EdgeInsets.all(screenWidth * 0.02),
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                              children: [
                                                // Day
                                                Text(
                                                  getFormattedDate(DateTime.parse(list[index]['dt_txt'])),
                                                  style: TextStyle(
                                                    fontSize: screenWidth * 0.035,
                                                    fontWeight: FontWeight.bold
                                                  ),
                                                  textAlign: TextAlign.center,
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                                
                                                // Weather Icon
                                                Image.network(
                                                  "https://openweathermap.org/img/wn/${list[index]['weather'][0]['icon']}@2x.png",
                                                  height: screenWidth * 0.2,
                                                  errorBuilder: (context, error, stackTrace) => 
                                                    Icon(Icons.error, size: screenWidth * 0.1),
                                                ),
                                                
                                                // Description
                                                Text(
                                                  list[index]['weather'][0]['description']?.toString() ?? 'No description',
                                                  style: TextStyle(fontSize: screenWidth * 0.03),
                                                  textAlign: TextAlign.center,
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                                
                                                // Temperature Range
                                                Text(
                                                  'Max: ${list[index]["main"]?['temp_max']?.toString() ?? 'N/A'} °C',
                                                  style: TextStyle(fontSize: screenWidth * 0.03),
                                                ),
                                                Text(
                                                  'Min: ${list[index]["main"]?['temp_min']?.toString() ?? 'N/A'} °C',
                                                  style: TextStyle(fontSize: screenWidth * 0.03),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                }
                              ),
                            ),
                          ],
                        ),
                      ),
      ),
    );
  }
}