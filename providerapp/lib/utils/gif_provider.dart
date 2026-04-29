import 'package:flutter/cupertino.dart';
import 'package:gif/gif.dart';

class GifControllerProvider extends ChangeNotifier{
  late GifController _gifController;

  void setController(TickerProvider vsync){
    _gifController=GifController(vsync: vsync);
  }


  GifController get gifController => _gifController;

  void stopAnimation(){
    _gifController.stop();
    notifyListeners();
  }

  void repeatAnimation(){
    _gifController.repeat(reverse: true);
    notifyListeners();
  }
}