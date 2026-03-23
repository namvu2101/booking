import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String apiUrl =
      "https://api.open-meteo.com/v1/forecast?latitude=21.033333&longitude=105.849998&hourly=temperature_2m";

  void fetchLocation() async {
    var response = await http.get(Uri.parse(apiUrl));
    var res = json.decode(response.body);
    print('Response status: $res');
  }

  @override
  void initState() {
    super.initState();
    fetchLocation();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: const Center(child: Text('Welcome to the Home Screen!')),
    );
  }
}
