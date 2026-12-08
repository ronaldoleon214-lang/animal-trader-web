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

  String _assetUrl(String assetPath) {
    return Uri.base.resolve('assets/$assetPath').toString();
  }

  Map<String, dynamic> _demoUser({
    String email = 'demo@animaltrader.xyz',
    String name = 'Rancho El Roble',
    String phone = '+52 55 1234 5678',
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
      'photo': _assetUrl('assets/post/profile_1.png'),
      'background': _assetUrl('assets/post/post_1.png'),
      'date_creation': '2024-01-01T00:00:00.000Z',
      'otid': 1,
      'rfc': '',
      'direction': '',
      'cp': '',
      'colony': '',
      'birth': '',
      'biography': 'Ganadería de registro y trading de ganado bovino.',
      'sex': '',
      'tiktok': '',
      'facebook': '',
      'website': '',
      'extra_phone': '',
      'extra_email': '',
      'towid': 1,
      'town': 'Monterrey',
      'staid': 1,
      'state': 'Nuevo León',
      'grid': [],
    };
  }

  List<Map<String, dynamic>> _demoPosts({required bool isBusiness}) {
    final items = isBusiness
        ? [
            {
              'anid': 101,
              'name': 'Ganadería San Marcos',
              'avatar': _assetUrl('assets/post/profile_2.png'),
              'image': _assetUrl('assets/post/post_5.png'),
              'bio': 'Criadores certificados Brahman y Nelore',
              'desc': 'Lote de 12 toretes Brahman gris de registro, 18 meses, excelente genética.',
              'price': 48500,
              'tel': '+52 81 4520 1122',
              'likes': 34,
              'date': 'Hace 2 horas',
            },
            {
              'anid': 102,
              'name': 'Rancho Santa Fe',
              'avatar': _assetUrl('assets/post/profile_3.png'),
              'image': _assetUrl('assets/post/post_6.png'),
              'bio': 'Genética Angus y Brangus',
              'desc': 'Novillas Brangus cargadas, 22 meses, vacunación completa y certificado sanitario.',
              'price': 36000,
              'tel': '+52 66 7890 3344',
              'likes': 21,
              'date': 'Hace 5 horas',
            },
            {
              'anid': 103,
              'name': 'Hacienda Los Álamos',
              'avatar': _assetUrl('assets/post/profile_4.png'),
              'image': _assetUrl('assets/post/post_7.png'),
              'bio': 'Subastas y exportación',
              'desc': 'Semental Simmental de 28 meses listo para empadre, peso 780 kg.',
              'price': 65000,
              'tel': '+52 33 2211 9988',
              'likes': 47,
              'date': 'Ayer',
            },
          ]
        : [
            {
              'anid': 1,
              'name': 'Rancho El Roble',
              'avatar': _assetUrl('assets/post/profile_1.png'),
              'image': _assetUrl('assets/post/post_1.png'),
              'bio': 'Ganadería de registro',
              'desc': 'Excelente jornada de pesaje y selección de sementales Brahman en el potrero norte.',
              'price': 0,
              'tel': '',
              'likes': 42,
              'date': 'Hace 1 hora',
            },
            {
              'anid': 2,
              'name': 'Ganadería San Marcos',
              'avatar': _assetUrl('assets/post/profile_2.png'),
              'image': _assetUrl('assets/post/post_2.png'),
              'bio': 'Criadores certificados',
              'desc': 'Nuevas crías de temporada listas para destete con excelente ganancia diaria de peso.',
              'price': 0,
              'tel': '',
              'likes': 29,
              'date': 'Hace 3 horas',
            },
            {
              'anid': 3,
              'name': 'Rancho Santa Fe',
              'avatar': _assetUrl('assets/post/profile_3.png'),
              'image': _assetUrl('assets/post/post_3.png'),
              'bio': 'Genética Angus y Brangus',
              'desc': 'Preparando ejemplares para la próxima exposición nacional ganadera.',
              'price': 0,
              'tel': '',
              'likes': 63,
              'date': 'Hace 6 horas',
            },
            {
              'anid': 4,
              'name': 'Hacienda Los Álamos',
              'avatar': _assetUrl('assets/post/profile_4.png'),
              'image': _assetUrl('assets/post/post_4.png'),
              'bio': 'Subastas y exportación',
              'desc': 'Manejo de praderas rotacionales y suplementación mineral para hato lechero.',
              'price': 0,
              'tel': '',
              'likes': 18,
              'date': 'Ayer',
            },
          ];

    return items
        .map((item) => {
              'information': {
                'anid': item['anid'],
                'biography': item['bio'],
                'description': item['desc'],
                'type': isBusiness ? 'BUSINESS' : 'POST',
                'price': item['price'],
                'tel': item['tel'],
                'likes': item['likes'],
                'islike': false,
                'status': 'ACTIVE',
                'date_creation': item['date'],
                'gallery': [
                  {
                    'gallid': item['anid'],
                    'name': item['image'],
                    'position': 1,
                    'type': 'image',
                    'size': 1024,
                    'status': 'ACTIVE',
                  }
                ],
                'comment': [],
                'all_comments': 0,
              },
              'user': {
                'name_user': item['name'],
                'last_name_user': '',
                'user': (item['name'] as String).toLowerCase().replaceAll(' ', '_'),
                'photo': item['avatar'],
                'email': 'contacto@animaltrader.xyz',
                'uid': item['anid'],
              },
            })
        .toList();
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

    if (apiUrl.startsWith('/post?') || apiUrl.startsWith('/post/')) {
      final isBusiness = apiUrl.contains('type=BUSINESS');
      return http.Response(
        jsonEncode({'success': true, 'data': _demoPosts(isBusiness: isBusiness)}),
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
