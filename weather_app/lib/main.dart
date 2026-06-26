import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String city = "Bahawalpur";
  double temp = 0;
  int humid = 50;
  double windspeed = 0;
  double feelslike = 0;
  double fontSize = 20;
  String humidity = "https://www.flaticon.com/free-icon/humidity_9342439";
  String feels = "https://www.flaticon.com/free-icon/celsius_481431";
  String wind = "https://pikbest.com/png-images/cloudy-wind-icon_9286493.html";
  TextEditingController citycontroller = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getweather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade700,
        title: const Text("Weather App"),
      ),
      body: Center(
          child: Container(
        padding: const EdgeInsets.all(20),
        margin: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              children: [
                Expanded(
                  child: SearchBar(
                      controller: citycontroller,
                      hintText: "Search City",
                      onChanged: (value) {
                        city = value;
                      },
                      shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.all(Radius.circular(20))))),
                ),
                IconButton(
                    onPressed: () {
                      getweather();
                    },
                    icon: Icon(Icons.search))
              ],
            ),
            Text("$temp°C",
                style: TextStyle(
                    fontSize: 70,
                    fontStyle: FontStyle.italic,
                    color: Colors.blue.shade700)),
            const SizedBox(
              height: 10,
            ),
            Text(city,
                style: TextStyle(fontSize: 32, fontStyle: FontStyle.italic)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    color: Color.fromARGB(60, 44, 43, 43),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                          width: 30,
                          height: 30,
                          child: Icon(Icons.water_drop,
                              size: 30, color: Colors.blue.shade700)),
                      Text("$humid%",
                          style: TextStyle(
                              fontSize: fontSize, fontStyle: FontStyle.italic)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(
                      Radius.circular(20),
                    ),
                    color: Color.fromARGB(60, 44, 43, 43),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                          width: 30,
                          height: 30,
                          child: Icon(Icons.air,
                              size: 30, color: Colors.blue.shade700)),
                      Text("windspeed m/s",
                          style: TextStyle(
                              fontSize: fontSize, fontStyle: FontStyle.italic)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    color: Color.fromARGB(60, 44, 43, 43),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                          width: 30,
                          height: 30,
                          child: Icon(Icons.thermostat,
                              size: 30, color: Colors.blue.shade700)),
                      Text("feelslike ",
                          style: TextStyle(
                              fontSize: fontSize, fontStyle: FontStyle.italic)),
                    ],
                  ),
                ),
              ],
            )
          ],
        ),
      )),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> getweather() async {
    String apikey = "e34bcdebf2dbbd7eec8635158824d0b8";
    String url =
        "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apikey&units=metric";
    var response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      setState(() {
        temp = data["main"]["temp"];
        city = data["name"];
        humid = data["main"]["humidity"];
        // windspeed = data["wind"]["speed"];
        // feelslike = data["main"]["feels_like"];
      });
    }
  }
}
