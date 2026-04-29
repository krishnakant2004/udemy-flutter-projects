import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

class SpeechService {
  final stt.SpeechToText _speech = stt.SpeechToText();
  final FlutterTts _tts = FlutterTts();
  String? recogniseText="";

  bool _isListening = false;

  bool get isListening => _isListening;

  Future<void> initialize() async {
    _isListening = await _speech.initialize();
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(1);
    await _tts.setPitch(1);
    await _tts.setVolume(1);
  }

  Future<String?> startListening() async {
    bool available = await _speech.initialize(
      onStatus: (val){
        if (_isListening==true  && (val == 'done' || val == 'notListening')) {
            _isListening=true;
          //startListening(); // Restart listening after each session ends
        }
      },
      onError: (val) {
        startListening(); // Restart in case of errors
      },

    );

    if (available) {
      print("$_isListening");
      _speech.listen(
        onResult: (val) =>   val.recognizedWords,
        listenFor: const Duration(seconds: 180),  // Duration of one listening session
        pauseFor:const Duration(seconds: 3),    // Pause between listening sessions
        cancelOnError: false,
        partialResults: false,
        onDevice: true,
        listenMode: stt.ListenMode.dictation,
      );
    }else{
      // Handle unavailability or permission issues
      await speak("Speech recognition is not available.");
    }
  }


  Future<void> stopListening() async {
    if (!_isListening) return;

    _speech.stop();
    _isListening = false;
  }

  Future<void> speak(String text) async {
    await _tts.speak(text);
  }

  Future<void> stopSpeaking() async {
    await _tts.stop();
  }
}