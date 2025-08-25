import 'package:flutter/material.dart';
import '../Animation/PageRouteAnimation.dart';
import 'weather_data_screen.dart';

class WeatherSearchScreen extends StatefulWidget
{
  const WeatherSearchScreen({super.key});

  @override
  State<WeatherSearchScreen> createState()=>WeatherSearchScreenState();
}

class WeatherSearchScreenState extends State<WeatherSearchScreen>
{
  final TextEditingController _cityName = TextEditingController();
  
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
      body: SingleChildScrollView(
        child: Container(
          height: screenHeight,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [ 
                Colors.blue.shade50,
                Colors.blue.shade50,
                Colors.blue.shade200,
                Colors.blue.shade100,
                Colors.blue.shade300
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter
            )
          ),
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Weather Image
                  Image.asset(
                    "Images/rain.png",
                    height: isPortrait ? screenHeight * 0.2 : screenHeight * 0.3,
                    width: isPortrait ? screenWidth * 0.5 : screenWidth * 0.3,
                    fit: BoxFit.contain,
                  ),
                  
                  SizedBox(height: screenHeight * 0.03),
                  
                  // Title
                  Text(
                    "Search Weather",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: screenWidth * 0.08,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  
                  SizedBox(height: screenHeight * 0.06),
                  
                  // Current Location Button
                  SizedBox(
                    width: screenWidth * 0.7,
                    height: screenHeight * 0.06,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context, 
                          MaterialPageRoute(builder: (context) => const WeatherDataScreen())
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(screenWidth * 0.02)
                        ),
                      ),
                      child: Text(
                        "Current Location",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: screenWidth * 0.04
                        ),
                      ),
                    ),
                  ),
                  
                  SizedBox(height: screenHeight * 0.02),
                  
                  // Divider Text
                  Text(
                    'or',
                    style: TextStyle(fontSize: screenWidth * 0.04),
                  ),
                  
                  SizedBox(height: screenHeight * 0.03),
                  
                  // City Input Field
                  SizedBox(
                    width: screenWidth * 0.8,
                    child: TextField(
                      controller: _cityName,
                      decoration: InputDecoration(
                        suffixIcon: Icon(Icons.search, size: screenWidth * 0.06),
                        hintText: "City",
                        labelText: "City Name",
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        labelStyle: TextStyle(fontSize: screenWidth * 0.04),
                        enabledBorder: OutlineInputBorder(
                          borderSide: const BorderSide(color: Colors.black),
                          borderRadius: BorderRadius.circular(screenWidth * 0.02),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: const BorderSide(color: Colors.black),
                          borderRadius: BorderRadius.circular(screenWidth * 0.02),
                        ),
                      ),
                    ),
                  ),
                  
                  SizedBox(height: screenHeight * 0.04),
                  
                  // Search Button
                  SizedBox(
                    width: screenWidth * 0.5,
                    height: screenHeight * 0.06,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_cityName.text.isNotEmpty) {
                          Navigator.push(
                            context, 
                            PageRouteAnimation(WeatherDataScreen(city: _cityName.text))
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(screenWidth * 0.02)
                        ),
                      ),
                      child: Text(
                        "Search",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: screenWidth * 0.04
                        ),
                      ),
                    ),
                  ),
                  
                  // Add some bottom padding for better spacing on small screens
                  SizedBox(height: screenHeight * 0.05),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}