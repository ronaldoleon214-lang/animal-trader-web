import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Network{
  final String _url = 'https://api-dev.animaltrader.xyz/api/v1';
  var token;

  _getToken() async{
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    token = jsonDecode(localStorage.getString('token')??'')['token'];
  }

  authData(data, apiUrl) async {
    var fullUrl = _url + apiUrl;

    return await http.post(
      Uri.parse(fullUrl),
      body : jsonEncode(data),
      headers : _setHeaders()
    );
  }

  getData(apiUrl) async {
    var fullUrl = _url + apiUrl;

    await _getToken();

    return await http.get(
      Uri.parse(fullUrl),
      headers : _setHeaders()
    );
  }
  
  deleteData(apiUrl) async {
    var fullUrl = _url + apiUrl;

    await _getToken();

    return await http.delete(
      Uri.parse(fullUrl),
      headers : _setHeaders()
    );
  }

   updateData(data, apiUrl) async {
    var fullUrl = _url + apiUrl;

    await _getToken();

    return await http.put(
      Uri.parse(fullUrl),
      body : jsonEncode(data),
      headers : _setHeaders()
    );
  }

  setData(data, apiUrl) async {
    var fullUrl = _url + apiUrl;

    await _getToken();

    return await http.post(
      Uri.parse(fullUrl),
      body : jsonEncode(data),
      headers : _setHeaders()
    );
  }

  setMultiparte(apiUrl, filename, uid, typeImage) async {
    var fullUrl = _url + apiUrl;

    await _getToken();

    var request = http.MultipartRequest('POST', Uri.parse(fullUrl));
    
    request.headers.addAll(_setHeaders());
    
    request.fields['uid'] = '$uid';
    request.fields['type'] = '$typeImage';

    request.files.add(
      await http.MultipartFile.fromPath('file', filename)
    );
    
    var response = await request.send();    
    return response;
  }

  _setHeaders() => {
    'Content-type' : 'application/json',
    'Accept' : 'application/json',
    'Authorization' : 'Bearer $token'
  };

}
