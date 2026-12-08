import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Network {
  static const bool demoMode = true;
  final String _url = 'https://api-dev.animaltrader.xyz/api/v1';
  var token;

  _getToken() async {
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    final raw = localStorage.getString('token');
    if (raw != null && raw.isNotEmpty) {
      final decoded = jsonDecode(raw);
      token = decoded is Map ? decoded['token'] : decoded;
    }
  }

  Map<String, dynamic> _demoUser({
    String email = 'demo@animaltrader.xyz',
    String name = 'Usuario Demo',
    String phone = '',
    String rol = 'CLIENT',
  }) {
    return {
      'uid': 1,
      'name': name,
      'last_name': '',
      'remember_token': null,
      'user': email.split('@').first,
      'email': email,
      'password': null,
      'phone': phone,
      'rol': rol,
      'status': 'ACTIVE',
      'photo': '',
      'background': '',
      'date_creation': '2024-01-01T00:00:00.000Z',
      'otid': 1,
      'rfc': '',
      'direction': '',
      'cp': '',
      'colony': '',
      'birth': '',
      'biography': 'Cuenta de demostración en Animal Trader Web',
      'sex': '',
      'tiktok': '',
      'facebook': '',
      'website': '',
      'extra_phone': '',
      'extra_email': '',
      'towid': 1,
      'town': '',
      'staid': 1,
      'state': '',
      'grid': [],
    };
  }

  http.Response _demoResponse(String apiUrl, [dynamic data]) {
    final map = data is Map ? data : <String, dynamic>{};

    if (apiUrl.startsWith('/login/recover')) {
      return http.Response(
        jsonEncode({'success': true, 'message': 'Modo demo: correo simulado'}),
        200,
      );
    }

    if (apiUrl.startsWith('/login') || apiUrl.startsWith('/register')) {
      final email = (map['email'] ?? 'demo@animaltrader.xyz').toString();
      final name = (map['name'] ?? email.split('@').first).toString();
      final phone = (map['phone'] ?? '').toString();
      final rol = (map['rol'] ?? 'CLIENT').toString();

      return http.Response(
        jsonEncode({
          'success': true,
          'token': {'token': 'demo-token-animaltrader'},
          'user': _demoUser(email: email, name: name, phone: phone, rol: rol),
        }),
        200,
      );
    }

    if (apiUrl.startsWith('/users/search')) {
      return http.Response(
        jsonEncode({'success': true, 'data': _demoUser()}),
        200,
      );
    }

    if (apiUrl.startsWith('/modal')) {
      return http.Response(jsonEncode({'data': []}), 404);
    }

    return http.Response(
      jsonEncode({
        'success': true,
        'message': 'Modo demo',
        'data': [],
      }),
      200,
    );
  }

  Future<http.Response> authData(data, String apiUrl) async {
    if (demoMode) {
      return _demoResponse(apiUrl, data);
    }
    var fullUrl = _url + apiUrl;

    return await http.post(
      Uri.parse(fullUrl),
      body: jsonEncode(data),
      headers: _setHeaders(),
    );
  }

  Future<http.Response> getData(String apiUrl) async {
    if (demoMode) {
      return _demoResponse(apiUrl);
    }
    var fullUrl = _url + apiUrl;

    await _getToken();

    return await http.get(
      Uri.parse(fullUrl),
      headers: _setHeaders(),
    );
  }

  Future<http.Response> deleteData(String apiUrl) async {
    if (demoMode) {
      return _demoResponse(apiUrl);
    }
    var fullUrl = _url + apiUrl;

    await _getToken();

    return await http.delete(
      Uri.parse(fullUrl),
      headers: _setHeaders(),
    );
  }

  Future<http.Response> updateData(data, String apiUrl) async {
    if (demoMode) {
      return _demoResponse(apiUrl, data);
    }
    var fullUrl = _url + apiUrl;

    await _getToken();

    return await http.put(
      Uri.parse(fullUrl),
      body: jsonEncode(data),
      headers: _setHeaders(),
    );
  }

  Future<http.Response> setData(data, String apiUrl) async {
    if (demoMode) {
      return _demoResponse(apiUrl, data);
    }
    var fullUrl = _url + apiUrl;

    await _getToken();

    return await http.post(
      Uri.parse(fullUrl),
      body: jsonEncode(data),
      headers: _setHeaders(),
    );
  }

  setMultiparte(apiUrl, filename, uid, typeImage) async {
    if (demoMode) {
      return _demoResponse(apiUrl);
    }
    var fullUrl = _url + apiUrl;

    await _getToken();

    var request = http.MultipartRequest('POST', Uri.parse(fullUrl));

    request.headers.addAll(_setHeaders());

    request.fields['uid'] = '$uid';
    request.fields['type'] = '$typeImage';

    request.files.add(
      await http.MultipartFile.fromPath('file', filename),
    );

    var response = await request.send();
    return response;
  }

  _setHeaders() => {
        'Content-type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      };
}
