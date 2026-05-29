import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geocoding/geocoding.dart';
import 'package:firebase_database/firebase_database.dart';
import 'auto_layout.dart';
import 'form_field.dart';
import 'button.dart';

class MapsMenu extends StatefulWidget {
  @override
  _MapsMenuState createState() => _MapsMenuState();
}

class _MapsMenuState extends State<MapsMenu> {
  final TextEditingController latitudeController = TextEditingController();
  final TextEditingController longitudeController = TextEditingController();
  final TextEditingController locationController = TextEditingController();

  double? latitude = -7.250445;
  double? longitude = 112.768845;
  String? timestamp;


  bool useFirebase = false;
  MapController mapController = MapController();
  bool isFullScreen = false;

Future<void> fetchLatestDataFromFirebase() async {
  try {
    final databaseReference = FirebaseDatabase.instance.ref('data_sensor');
    final snapshot = await databaseReference.orderByKey().limitToLast(1).get();

    if (snapshot.exists) {
      final data = snapshot.value as Map;
      final latestKey = data.keys.first; // Mendapatkan kunci terbaru
      final latestData = data[latestKey] as Map;

      // Mendapatkan timestamp dari data
      timestamp = latestData['timestamp'] ?? DateTime.now().toIso8601String();

      final lat = latestData['latitude'] as double?;
      final lon = latestData['longitude'] as double?;

      if (lat != null && lon != null) {
        setState(() {
          latitude = lat;
          longitude = lon;
          latitudeController.text = lat.toString();
          longitudeController.text = lon.toString();
        });
        // Menampilkan timestamp di snackbar atau tempat lain
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Latest data fetched at $timestamp')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Latitude or Longitude data is missing in Firebase.')),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No data found in Firebase.')),
      );
    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Failed to fetch data: $e')),
    );
  }
}


  Future<void> getLocationName(double lat, double lon) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lon);
      if (placemarks.isNotEmpty) {
        Placemark placemark = placemarks[0];
        setState(() {
          locationController.text = '${placemark.name}, ${placemark.locality}, ${placemark.country}';
        });
      }
    } catch (e) {
      setState(() {
        locationController.text = 'Unable to fetch location';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AutoLayout(),
            SizedBox(height: 29.0),
            Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: Text(
                "FIND YOUR LOCATION!",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 29.0),
            Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16.0),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      Text(
        "Use Firebase Data",
        style: TextStyle(
          fontSize: 16, 
          fontWeight: FontWeight.normal,
        ),
      ),
      SizedBox(width: 10),
      Switch(
        value: useFirebase,
        onChanged: (value) {
          setState(() {
            useFirebase = value;
          });
          if (value) {
            fetchLatestDataFromFirebase();
          }
        },
      ),
    ],
  ),
),

SizedBox(height: 15.0),

  Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16.0),
  child: Row(
    children: [
      Text(
        "Time: ",
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 16,
          color: Colors.white,
        ),
      ),
      // Menampilkan timestamp jika ada
      if (timestamp != null) 
        Text(
          timestamp!,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16,
            color: Colors.white,
          ),
        ),
    ],
  ),
),
SizedBox(height: 27.0),


            SizedBox(height: 16.0),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                width: isFullScreen ? MediaQuery.of(context).size.width : 325,
                height: isFullScreen ? MediaQuery.of(context).size.height : 356,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: latitude == null || longitude == null
                    ? Center(
                        child: Text(
                          "Map will be here",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 16,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      )
                    : Stack(
                        children: [
                          FlutterMap(
                            mapController: mapController,
                            options: MapOptions(
                              center: LatLng(latitude!, longitude!),
                              zoom: 12.0,
                            ),
                            children: [
                              TileLayer(
                                urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                                subdomains: ['a', 'b', 'c'],
                              ),
                              MarkerLayer(
                                markers: [
                                  Marker(
                                    width: 80.0,
                                    height: 80.0,
                                    point: LatLng(latitude!, longitude!),
                                    builder: (ctx) => Icon(
                                      Icons.location_on,
                                      color: Colors.red,
                                      size: 40,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Positioned(
                            top: 10,
                            right: 10,
                            child: IconButton(
                              icon: Icon(
                                isFullScreen ? Icons.fullscreen_exit : Icons.fullscreen,
                                color: Colors.black,
                              ),
                              onPressed: () {
                                setState(() {
                                  isFullScreen = !isFullScreen;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
              ),
            ),
            SizedBox(height: 29.0),
            Padding(
  padding: const EdgeInsets.symmetric(horizontal: 19.0),
  child: NumericTextField(
    labelText: 'Latitude (°)',
    controller: latitudeController,
    isEnabled: !useFirebase,
    isReadOnly: false,
    showAlwaysLabel: useFirebase,
  ),
),

            SizedBox(height: 27.0),
            Padding(
  padding: const EdgeInsets.symmetric(horizontal: 19.0),
  child: NumericTextField(
    labelText: 'Longitude (°)',
    controller: longitudeController,
    isEnabled: !useFirebase,
    isReadOnly: false,
    showAlwaysLabel: useFirebase,
  ),
),


            SizedBox(height: 27.0),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: HoverButton(
  buttonText: 'FIND',
  onPressed: () {
    if (useFirebase) {
      if (latitude == null || longitude == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("No coordinates available from Firebase. Please try again.")),
        );
        return;
      }
    } else if (latitudeController.text.isEmpty || longitudeController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please fill in both latitude and longitude fields.")),
      );
      return;
    }

    final lat = useFirebase
        ? latitude
        : double.tryParse(latitudeController.text);
    final lon = useFirebase
        ? longitude
        : double.tryParse(longitudeController.text);

    if (lat == null || lon == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please enter valid numeric values for latitude and longitude.")),
      );
    } else {
      setState(() {
        latitude = lat;
        longitude = lon;
      });

      mapController.move(LatLng(latitude!, longitude!), 18.0);
      getLocationName(lat, lon);
    }
  },
),
                ),
              ),
            SizedBox(height: 27.0),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 19.0),
              child: Container(
                width: 320,
                child: TextField(
                  controller: locationController,
                  maxLines: null,
                  minLines: 1,
                  enabled: false,
                  decoration: InputDecoration(
                    labelText: 'Location Name',
                    labelStyle: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16,
                      color: Colors.white,
                    ),
                    contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 10.0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Color(0xFFA0A0A0)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Color(0xFFA0A0A0)),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Color(0xFFA0A0A0)),
                    ),
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                  ),
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(height: 25.0),
          ],
        ),
      ),
    );
  }
}