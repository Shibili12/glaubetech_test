import 'package:http/http.dart' as http;

class ApiService {
  Future<http.Response> getAlbumList() async {
    final uri = Uri.parse('https://jsonplaceholder.typicode.com/photos');
    return await http.get(uri);
  }

  Future<http.Response> getCountryList() async {
    final uri = Uri.parse(
        'https://countriesnow.space/api/v0.1/countries/population/cities');
    return await http.get(uri);
  }
}
