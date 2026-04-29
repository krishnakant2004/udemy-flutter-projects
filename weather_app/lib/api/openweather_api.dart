
class OpenWeatherAPI {

  String apiKey = '223be132bec6415db75100836240609';

  String apiUrl(double lat, double lon) {
    return 'http://api.weatherapi.com/v1/current.json?key=$apiKey&q=$lat,$lon';
  }


}
