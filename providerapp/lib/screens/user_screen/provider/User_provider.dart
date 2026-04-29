import 'package:flutter/cupertino.dart';
// import 'package:providerapp/utils/gif_provider.dart';

import '../../../utils/gif_provider.dart';

class UserProvider extends ChangeNotifier{
  GifControllerProvider _gifControllerProvider;
  String userImageUrl="https://wallpapercave.com/wp/wp6522801.jpg";

  UserProvider(this._gifControllerProvider);

}