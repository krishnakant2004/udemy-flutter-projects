import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:farmerdost/detectionPages/preservative_result.dart';
import 'package:http/http.dart' as http;

class CropPredictionForm extends StatefulWidget {
  const CropPredictionForm({super.key});

  @override
  State<CropPredictionForm> createState() => _CropPredictionFormState();
}

class _CropPredictionFormState extends State<CropPredictionForm> {
  final _formKey = GlobalKey<FormState>();

  String? nitrogen, phosphorus, potassium, temperature, humidity, pHValue, rainfall,state,city;



  Future<void> sendData(Map<String, String> data) async {
    final url = Uri.parse('http://172.16.108.16:5000/predict');
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode(data),  // Encoding data as JSON
      );

      if (response.statusCode == 200) {
        // Successfully got a prediction
        final result = jsonDecode(response.body)['prediction'];
        print("Prediction: $result");
      } else {
        print("Error ${response.statusCode}: ${response.body}");
      }
    } catch (e) {
      print("Something went wrong: $e");
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Crop Prediction Form'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text("Crop Recommendation System 🌱",style: TextStyle( fontSize:24,),),
                TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Nitrogen:',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty || int.tryParse(value)==null) {
                      return 'Please enter  nitrogen value in integer';
                    }
                    return null;
                  },
                  onChanged: (value) {
                    nitrogen = value.trim();
                  },
                ),
                const SizedBox(height: 10,),
                TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Phosphorus:',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty || int.tryParse(value)==null) {
                      return 'Please enter phosphorus value  in integer';
                    }
                    return null;
                  },
                  onChanged: (value) {
                    phosphorus = value.trim();
                  },
                ),
                const SizedBox(height: 10,),
                TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Potassium:',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty || int.tryParse(value)==null) {
                      return 'Please enter potassium value  in integer';
                    }
                    return null;
                  },
                  onChanged: (value) {
                    potassium = value.trim();
                  },
                ),
                const SizedBox(height: 10,),
                TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Temperature (°C):',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty || int.tryParse(value)==null) {
                      return 'Please enter temperature value  in integer';
                    }
                    return null;
                  },
                  onChanged: (value) {
                    temperature = value.trim();
                  },
                ),
                const SizedBox(height: 10,),
                TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Humidity (%):',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty || int.tryParse(value)==null) {
                      return 'Please enter humidity value  in integer';
                    }
                    return null;
                  },
                  onChanged: (value) {
                    humidity = value.trim();
                  },
                ),
                const SizedBox(height: 10,),
                TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'pH Value:',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty || int.tryParse(value)==null) {
                      return 'Please enter pH value  in integer';
                    }
                    return null;
                  },
                  onChanged: (value) {
                    pHValue = value.trim();
                  },
                ),
                const SizedBox(height: 10,),
                TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Rainfall (mm):',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty || int.tryParse(value)==null) {
                      return 'Please enter rainfall value in integer';
                    }
                    return null;
                  },
                  onChanged: (value) {
                    rainfall = value.trim();
                  },
                ),
                const SizedBox(height: 10,),
                TextFormField(
                  keyboardType: TextInputType.text,
                  decoration: const InputDecoration(
                    labelText: 'state:',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'in text alphabet';
                    }
                    return null;
                  },
                  onChanged: (value) {
                    state = value.trim();
                  },
                ),
                const SizedBox(height: 10,),
                TextFormField(
                  keyboardType: TextInputType.text,
                  decoration: const InputDecoration(
                    labelText: 'city:',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'enter valide city';
                    }
                    return null;
                  },
                  onChanged: (value) {
                    city = value.trim();
                  },
                ),
                const SizedBox(height: 16.0),
                ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                    // Navigator.push(context, MaterialPageRoute(builder: (context)=>PreservativeResult(result: ,),),);
                     await sendData({
                       'Nitrogen': nitrogen!,
                       'Phosphorus': phosphorus!,
                       'Potassium': potassium!,
                       'Temperature': temperature!,
                       'Humidity': humidity!,
                       'pH': pHValue!,
                       'Rainfall': rainfall!,
                       'City': city!,
                       'State': state!,
                     });
                    }
                  },
                  child: const Text('Predict Crop'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}