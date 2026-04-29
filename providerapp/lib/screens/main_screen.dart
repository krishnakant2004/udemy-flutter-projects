import 'package:flutter/material.dart';
import '../core/api_service.dart';
import '../core/speech_service.dart';
import '../widgets/listening_animation.dart';
import '../models/api_response.dart';
import '../core/app_config.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late ApiService _apiService;
  late SpeechService _speechService;
  String _responseText = "";
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _apiService = ApiService(baseUrl: AppConfig.baseUrl);
    _speechService = SpeechService();
    _speechService.initialize();
  }

  Future<void> _startListening() async {
    setState(() {
      _isListening = true;
    });
    String? text = await _speechService.startListening();

    if (text != null && text.isNotEmpty) {
      if (text.toLowerCase().contains("start")) {
        _processText(text.replaceAll("start", "").trim());
      } else {
        setState(() {
          _isListening = false;
        });
        _speechService.speak("Please say start first before giving me your prompt");
      }
    } else {
      setState(() {
        _isListening = false;
      });
      _speechService.speak("Sorry I can't recognize your voice, Please try again");
    }
  }

  Future<void> _stopListening() async {
    await _speechService.stopListening();
    _speechService.stopSpeaking();
    setState(() {
      _isListening = false;
    });
  }

  Future<void> _processText(String text) async {
    try {
      ApiResponse response = await _apiService.sendTextToBackend(text);
      setState(() {
        _responseText = response.responseText;
      });
      await _speechService.speak(_responseText);
    } catch (e) {
      setState(() {
        _responseText =
        "There is an error on process your prompt, please try again";
      });
      await _speechService.speak(_responseText);
    }
    setState(() {
      _isListening = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Blind Assist App'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ListeningAnimation(isListening: _isListening),
            const SizedBox(height: 20),
            Text(
              _responseText,
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isListening ? _stopListening : _startListening,
              child: Text(_isListening ? 'Stop' : 'Start'),
            )
          ],
        ),
      ),
    );
  }
}