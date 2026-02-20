import 'package:application/auth/controller/myinput.dart';
import 'package:application/auth/model/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final start = TextEditingController();
  final end = TextEditingController();
  bool isVisible = false;
  List<LatLng> routpoints = [const LatLng(7.3697, 12.3547)];
  List<Marker> markers = []; // Liste des marqueurs à afficher sur la carte

  Future<List<Location>> getLocationFromAddress(String address) async {
    try {
      return await locationFromAddress(address);
    } catch (e) {
      debugPrint("Error: $e");
      return [];
    }
  }

  Future<void> _fetchAddresses() async {
    final QuerySnapshot<Map<String, dynamic>> usersSnapshot =
        await FirebaseFirestore.instance.collection('Users').get();

    final List<UserModel> users =
        usersSnapshot.docs.map((doc) => UserModel.fromSnapshot(doc)).toList();

    final List<Location> locations = [];

    for (var user in users) {
      final address = user.address;

      try {
        final List<Location> locationResults =
            await locationFromAddress(address!);
        final Location location = locationResults.first;
        locations.add(location);
      } catch (e) {
        debugPrint('Error geocoding address: $e');
      }
    }

    final newMarkers = locations.asMap().entries.map((entry) {
      final int index = entry.key;
      final Location location = entry.value;

      return Marker(
        width: 40.0,
        height: 40.0,
        point: LatLng(location.latitude, location.longitude),
        child: GestureDetector(
          onTap: () {
            // Handle marker tap here
            // You can show a dialog or navigate to a new screen to display user information
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Center(child: Text('Informations')),
                content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Nom: ${users[index].name}'),
                    Text('Prenom: ${users[index].surname}'),
                    Text('Email: ${users[index].email}'),
                    Text('Numéro de Téléphone: ${users[index].phone}'),
                    Text('Address: ${users[index].address}'),
                    // Add other user information fields as needed
                  ],
                ),
                actions: [
                  TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.green,
                      ),
                      child: const Text(
                        'Close',
                      )),
                ],
              ),
            );
          },
          child: const Icon(
            Icons.location_on,
            color: Colors.red,
          ),
        ),
      );
    });

    setState(() {
      markers = newMarkers.toList();
    });
  }

  @override
  void initState() {
    super.initState();
    _fetchAddresses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF81C784),
        title: const Center(
          child: Text(
            "Map",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20.0,
            ),
          ),
        ),
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                MyInput(
                    controller: start,
                    hint: 'Entrez votre position (Quartier, ville)'),
                const SizedBox(
                  height: 15,
                ),
                MyInput(
                    controller: end,
                    hint: 'Entrez où vous voulez aller (Quartier, ville)'),
                const SizedBox(
                  height: 15,
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF81C784)),
                  onPressed: () async {
                    List<Location> startLocations =
                        await getLocationFromAddress(start.text);
                    List<Location> endLocations =
                        await getLocationFromAddress(end.text);

                    if (startLocations.isEmpty || endLocations.isEmpty) {
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text(
                              'Could not find location for the provided address.')));
                      return;
                    }

                    var startLocation = startLocations[0];
                    var endLocation = endLocations[0];

                    var v1 = startLocation.latitude;
                    var v2 = startLocation.longitude;
                    var v3 = endLocation.latitude;
                    var v4 = endLocation.longitude;

                    var url = Uri.parse(
                        'http://router.project-osrm.org/route/v1/driving/$v2,$v1;$v4,$v3?steps=true&annotations=true&geometries=geojson&overview=full');
                    var response = await http.get(url);
                    debugPrint(response.body);
                    setState(() {
                      routpoints = [];
                      var ruter = jsonDecode(response.body)['routes'][0]
                          ['geometry']['coordinates'];
                      for (int i = 0; i < ruter.length; i++) {
                        var reep = ruter[i].toString();
                        reep = reep.replaceAll("[", "");
                        reep = reep.replaceAll("]", "");
                        var lat1 = reep.split(',');
                        var long1 = reep.split(",");
                        routpoints.add(LatLng(
                            double.parse(lat1[1]), double.parse(long1[0])));
                      }
                      isVisible = true;
                      debugPrint(routpoints.toString());
                    });
                  },
                  child: const Text(
                    'Recherche',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                SizedBox(
                  height: 500,
                  width: 400,
                  child: Visibility(
                    visible: isVisible,
                    child: FlutterMap(
                      options: MapOptions(
                        initialCenter: routpoints.isNotEmpty
                            ? routpoints[0]
                            : const LatLng(52.05884, -1.345583),
                        initialZoom: 15,
                      ),
                      children: [
                        TileLayer(
                          urlTemplate:
                              'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                          userAgentPackageName: 'com.example.app',
                        ),
                        PolylineLayer(
                          polylines: [
                            Polyline(
                              points: routpoints,
                              color: Colors.blue,
                              strokeWidth: 9,
                            ),
                          ],
                        ),
                        MarkerLayer(markers: markers)
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
