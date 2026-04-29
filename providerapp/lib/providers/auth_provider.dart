import 'package:flutter/material.dart';
import '../core/auth_service.dart';
import '../core/speech_service.dart';
import '../models/user.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'dart:convert';

enum AuthState {
  initial,
  awaitingCommand,
  awaitingUsername,
  capturingFace,
  recordingVoice,
  processing,
  completed,
  error
}

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  final SpeechService _speechService = SpeechService();

  AuthState _authState = AuthState.initial;
  AuthState get authState => _authState;
  SpeechService get speechService => _speechService;
  String? text="";


  String _faceData = "";
  String _voiceData = "";
  String _errorMessage = "";
  String get errorMessage => _errorMessage;

  bool _isLogin = true;
  String? voiceText = "";


  AuthProvider(){
    _speechService.initialize();
  }

  void setLoginMode(){
    _isLogin = true;
    _changeState(AuthState.initial);
    _processState();
  }

  void setRegisterMode(){
    _isLogin = false;
    _changeState(AuthState.initial);
    _processState();
  }


  void _changeState(AuthState newState) {
    _authState = newState;
    notifyListeners();
  }

  void _processState() async {
    switch (_authState) {
      case AuthState.initial:

        _isLogin
            ? _speechService.speak("Ready to log you in, please say login to start")
            : _speechService.speak("Ready to register you, please say register to start");
        _changeState(AuthState.awaitingCommand);
        break;
      case AuthState.awaitingCommand:
        text = await _speechService.startListening();
        if (text != null &&
            ( _isLogin
                ? text!.toLowerCase().contains('login')
                : text!.toLowerCase().contains('register'))
        ) {
          _isLogin ?  _changeState(AuthState.capturingFace):  _changeState(AuthState.awaitingUsername);
        } else {
          _isLogin
              ?  _speechService.speak("Please say login to start")
              :  _speechService.speak("Please say register to start");
        }
        break;

      case AuthState.awaitingUsername:
        await _getUsername();
        if(_errorMessage.isNotEmpty) {
          _changeState(AuthState.awaitingCommand);
        } else{
          _changeState(AuthState.capturingFace);
        }
        break;
      case AuthState.capturingFace:
        await  _captureFace();
        if(_errorMessage.isEmpty) {
          _changeState(AuthState.recordingVoice);
        } else {
          _changeState(AuthState.awaitingCommand);
        }
        break;
      case AuthState.recordingVoice:
        await  _startVoiceRecording();
        if(_errorMessage.isEmpty) {
          _changeState(AuthState.processing);
        }
        else{
          _changeState(AuthState.awaitingCommand);
        }
        break;
      case AuthState.processing:
        await _processAuthentication();
        break;
      case AuthState.completed:
        break;
      case AuthState.error:
        _speechService.speak(_errorMessage);
        _changeState(AuthState.awaitingCommand);
        break;
      default:
        break;
    }
  }

  Future<void> _getUsername() async {
    await  _speechService.speak("Please say your username to start");
    voiceText = await _speechService.startListening();
    if(voiceText != null && voiceText!.isNotEmpty)
    {
      _errorMessage = "";
      notifyListeners();
      await _speechService.speak("username has been taken as $voiceText, Please wait");
    }
    else {
      _errorMessage =  "Sorry, I couldn't recognize your voice, Please try again.";
      notifyListeners();
    }
  }


  Future<void> _captureFace() async {
    await  _speechService.speak("Please look into your device camera");
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    if(pickedFile != null) {
      final imageFile = File(pickedFile.path);
      _faceData =  base64Encode(imageFile.readAsBytesSync());
      _errorMessage = "";
      notifyListeners();
      await _speechService.speak("Face captured successfully");
    }
    else{
      _errorMessage = "There is an error on accessing your face camera";
      notifyListeners();
    }

  }

  Future<void> _startVoiceRecording() async {
    await _speechService.speak("Please say the keyword to record your voice");
    String? voiceText = await _speechService.startListening();
    if (voiceText != null && voiceText.isNotEmpty) {
      _voiceData = voiceText;
      _errorMessage = "";
      notifyListeners();
      await _speechService.speak("Your voice recorded successfully");
    } else {
      _errorMessage =  "Sorry, I couldn't recognize your voice, Please try again.";
      notifyListeners();
    }
  }


  Future<void> _processAuthentication() async{
    try{
      if(_faceData.isEmpty || _voiceData.isEmpty) {
        _errorMessage = "Please capture your face and record your voice";
        _changeState(AuthState.error);
        return;
      }
      if(_isLogin){
        User user = await _authService.login(faceData: _faceData, voiceData: _voiceData);
        _speechService.speak("Login Successful!");
        _changeState(AuthState.completed);
        notifyListeners();
        // navigate to main screen
        if(true){
          //TODO: should not use build context
        }

      }
      else{
        User user = await _authService.register(username: voiceText?? "", faceData: _faceData, voiceData: _voiceData);
        _speechService.speak("Registration Successfull!");
        _changeState(AuthState.completed);
        notifyListeners();
      }

    }catch (e){
      _errorMessage = _isLogin
          ? "Login failed. Please try again"
          : "Registration failed. Please try again";
      _changeState(AuthState.error);
    }
  }



  @override
  void dispose() {
    _speechService.stopSpeaking();
    super.dispose();
  }

}