import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:lottie/lottie.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // TTS
  late final FlutterTts _flutterTts;
  String _textToSpeak = "Hello, this is a text-to-speech example.";

  // STT
  late stt.SpeechToText _speech;
  bool _isListening = false;
  String _selectedLocaleId = '';
  List<stt.LocaleName> _locales = [];

  @override
  void initState() {
    super.initState();
    _flutterTts = FlutterTts();
    _speech = stt.SpeechToText();
    _fetchLocales();
    _initializeSpeech();
  }

  Future<void> _initializeSpeech() async {
    await _speech.initialize();
  }

  Future<void> _fetchLocales() async {
    var availableLocales = await _speech.locales();
    setState(() {
      _locales = availableLocales;
      if (availableLocales.isNotEmpty) {
        _selectedLocaleId = availableLocales.first.localeId;

      }
    });
  }

  void _startListening() {
    if (!_isListening) {
      setState(() {
        _isListening = true;
      });
      _speech.listen(
        onResult: (result) {
          setState(() {
            _textToSpeak =
                result.recognizedWords; // Update the text with recognized words
          });
        },
        listenFor: const Duration(seconds: 30),
        partialResults: true,
        localeId: 'en-US', // Specify locale as needed
      );
    }
  }

  void _stopListening() {
    if (_isListening) {
      setState(() {
        _isListening = false;
      });
      _speech.stop();
    }
  }

  Future<void> _speak() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setPitch(1.0);
    await _flutterTts.speak(_textToSpeak);
  }

  bool animation_chatbot = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onLongPressStart: (details) {
          print(details);
          _textToSpeak = "";
          _startListening();
        },
        onLongPressEnd: (details)async {
          print(details);
          _stopListening();
          await Future.delayed(const Duration(milliseconds: 500));
          setState(() {
            animation_chatbot = true;
          });
          await _speak();
          setState(() {
            animation_chatbot = false;
          });
        },
        child: Stack(
          children: [
            _buildBackground(),
            _buildAnimation(),
            _buildDisplayText(),
            _buildSpeechButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildBackground() {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color.fromARGB(255, 220, 129, 230).withOpacity(0.7),
            const Color.fromARGB(0, 80, 84, 227),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
    );
  }

  Widget _buildAnimation() {
    return Center(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaY: 10, sigmaX: 10),
        child: Lottie.asset(
          'assets/animation.json',
          repeat: animation_chatbot,
          animate: true,
        ),
      ),
    );
  }

  Widget _buildSpeechButton() {
    return Positioned(
      bottom: -3,
      left: 250,
      child: Lottie.asset(
        'assets/aivoiceAssistance.json',
        width: 170,
        height: 100,
        repeat: _isListening,
        animate: true,
      ),

    );
  }

  Widget _buildDisplayText() {
    return Positioned(
      bottom: 70,
      right: 30,
      child: SizedBox(
        height: 200,
        width: 300,
        child: Text(
          _textToSpeak,
          style: const TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
    );
  }
}
