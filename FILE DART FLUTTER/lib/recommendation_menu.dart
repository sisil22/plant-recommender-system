import 'package:flutter/material.dart';
import 'form_field.dart';
import 'button.dart';
import 'auto_layout.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:firebase_database/firebase_database.dart';

class RecommendationMenu extends StatefulWidget {
  @override
  _RecommendationMenuState createState() => _RecommendationMenuState();
}

class _RecommendationMenuState extends State<RecommendationMenu> {
  final TextEditingController nitrogenController = TextEditingController();
  final TextEditingController phosphorusController = TextEditingController();
  final TextEditingController potassiumController = TextEditingController();
  final TextEditingController temperatureController = TextEditingController();
  final TextEditingController humidityController = TextEditingController();
  final TextEditingController phController = TextEditingController();
  final TextEditingController recommendationController = TextEditingController();
  final TextEditingController calinskiHarabaszIndexController = TextEditingController();
  final TextEditingController computationTimeController = TextEditingController();

  String? timestamp;

  bool isFirebaseData = false;

  bool isNumeric(String input) {
    final numericRegex = RegExp(r'^-?\d*\.?\d+$');
    return numericRegex.hasMatch(input);
  }

  // Fungsi untuk mendapatkan rekomendasi dari API Flask
  Future<void> getRecommendation() async {
    final String url = 'http://192.168.134.76:5000/apiformyrecommenderapp'; // Ganti dengan URL API jika diperlukan ( karena API nya kadang ganti-ganti)

    final Map<String, dynamic> inputData = {
      'N': double.parse(nitrogenController.text),
      'P': double.parse(phosphorusController.text),
      'K': double.parse(potassiumController.text),
      'temperature': double.parse(temperatureController.text),
      'humidity': double.parse(humidityController.text),
      'ph': double.parse(phController.text),
    };

    try {
      // Kirim data ke API
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(inputData),
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        // Ambil rekomendasi dan tampilkan di TextField
        recommendationController.text = responseData['recommended_crop'];
        calinskiHarabaszIndexController.text = responseData['ch_index'].toString();
        computationTimeController.text = responseData['computation_time'].toString();
      } else {
        // Jika API gagal memberikan respons yang benar
        recommendationController.text = 'Failed to get recommendation.';
        calinskiHarabaszIndexController.text = 'Error';
        computationTimeController.text = 'Error';
      }
    } catch (e) {
      // Jika terjadi error pada koneksi
      recommendationController.text = 'Error: $e';
      calinskiHarabaszIndexController.text = 'Error';
      computationTimeController.text = 'Error';
    }
  }

  // Fungsi untuk mengambil data dari Firebase
 void getLatestFirebaseData() {
  final databaseReference = FirebaseDatabase.instance.ref('data_sensor');
  
  // Mengambil data terbaru berdasarkan timestamp
  databaseReference.orderByChild('timestamp').limitToLast(1).onValue.listen((DatabaseEvent event) {
    if (event.snapshot.exists) {
      var data = event.snapshot.value as Map<dynamic, dynamic>;
      data.forEach((key, value) {
        setState(() {
          nitrogenController.text = value['nitrogen'].toString();
          phosphorusController.text = value['phosphorus'].toString();
          potassiumController.text = value['potassium'].toString();
          temperatureController.text = value['temperature'].toString();
          humidityController.text = value['humidity'].toString();
          phController.text = value['pH'].toString();
          timestamp = value['timestamp'].toString();
        });
      });
    } else {
      print('No data available');
    }
  });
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
                "GET YOUR RECOMMENDATION!",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 29.0),

            // Switch untuk memilih antara Firebase atau input manual
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Text("Use Firebase Data"),
                  Switch(
                    value: isFirebaseData,
                    onChanged: (bool value) {
                      setState(() {
                        isFirebaseData = value;
                        if (isFirebaseData) {
                          getLatestFirebaseData(); // Ambil data dari Firebase jika ON
                        }
                      });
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


            // Input fields yang akan menampilkan data Firebase jika switch ON
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: NumericTextField(
                labelText: 'Nitrogen (N)',
                controller: nitrogenController,
                isEnabled: !isFirebaseData,
                isReadOnly: false,
                showAlwaysLabel: isFirebaseData,
              ),
            ),

            SizedBox(height: 27.0),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: NumericTextField(
                labelText: 'Phosphorus (P)',
                controller: phosphorusController,
                isEnabled: !isFirebaseData,
                isReadOnly: false,
                showAlwaysLabel: isFirebaseData,
              ),
            ),

            SizedBox(height: 27.0),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: NumericTextField(
                labelText: 'Potassium (K)',
                controller: potassiumController,
                isEnabled: !isFirebaseData,
                isReadOnly: false,
                showAlwaysLabel: isFirebaseData,
              ),
            ),

            SizedBox(height: 27.0),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: NumericTextField(
                labelText: 'Temperature (°C)',
                controller: temperatureController,
                isEnabled: !isFirebaseData,
                isReadOnly: false,
                showAlwaysLabel: isFirebaseData,
              ),
            ),

            SizedBox(height: 27.0),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: NumericTextField(
                labelText: 'Humidity (%)',
                controller: humidityController,
                isEnabled: !isFirebaseData,
                isReadOnly: false,
                showAlwaysLabel: isFirebaseData,
              ),
            ),

            SizedBox(height: 27.0),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: NumericTextField(
                labelText: 'pH',
                controller: phController,
                isEnabled: !isFirebaseData,
                isReadOnly: false,
                showAlwaysLabel: isFirebaseData,
              ),
            ),

            SizedBox(height: 27.0),

            // Menampilkan Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Align(
                alignment: Alignment.centerRight,
                child: HoverButton(
                  buttonText: 'GET',
                  onPressed: () {
                    // Validasi input sebelum menampilkan hasil rekomendasi
                    if (nitrogenController.text.isEmpty ||
                        phosphorusController.text.isEmpty ||
                        potassiumController.text.isEmpty ||
                        temperatureController.text.isEmpty ||
                        humidityController.text.isEmpty ||
                        phController.text.isEmpty) {
                      // Tampilkan pesan jika ada field kosong
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Please fill in all fields."),
                        ),
                      );
                    } else if (!isNumeric(nitrogenController.text) ||
                               !isNumeric(phosphorusController.text) ||
                               !isNumeric(potassiumController.text) ||
                               !isNumeric(temperatureController.text) ||
                               !isNumeric(humidityController.text) ||
                               !isNumeric(phController.text)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Please enter valid numeric values."),
                        ),
                      );
                    } else {
                      getRecommendation();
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
      controller: recommendationController,
      maxLines: null,
      minLines: 1,
      enabled: false,
      decoration: InputDecoration(
        labelText: 'Recommendation',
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

SizedBox(height: 27.0),

Padding(
  padding: const EdgeInsets.symmetric(horizontal: 19.0),
  child: Container(
    width: 320,
    child: TextField(
      controller: calinskiHarabaszIndexController,
      maxLines: null,
      minLines: 1,
      enabled: false,
      decoration: InputDecoration(
        labelText: 'Calinski Harabasz Index Score',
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

SizedBox(height: 27.0),

Padding(
  padding: const EdgeInsets.symmetric(horizontal: 19.0),
  child: Container(
    width: 320,
    child: TextField(
      controller: computationTimeController,
      maxLines: null,
      minLines: 1,
      enabled: false,
      decoration: InputDecoration(
        labelText: 'Computation',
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