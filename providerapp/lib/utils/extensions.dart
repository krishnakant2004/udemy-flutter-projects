import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// import 'package:providerapp/utils/gif_provider.dart';

import '../screens/user_screen/provider/User_provider.dart';
import 'gif_provider.dart';

extension ProviderExtension on BuildContext{
  UserProvider get userProvider => Provider.of<UserProvider>(this,listen: false);
  GifControllerProvider get gifProvider => Provider.of<GifControllerProvider>(this,listen: false);
}
