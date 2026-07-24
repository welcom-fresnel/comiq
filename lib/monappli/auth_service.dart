import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;

class AuthService {
  static const String baseUrl = 'http://192.168.100.8:8000';

  Map<String, String> _headers({String? token}) {
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  Future<Map<String, dynamic>> signup(String username, String password, String email) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/signup/'),
        headers: _headers(),
        body: json.encode({
          'username': username,
          'password': password,
          'email': email,
        }),
      );

      print('response status code: ${response.statusCode}');
      print('response body: ${response.body}');

      final responseData = json.decode(response.body);

      if (response.statusCode == 201) {
        return {
          'success': true,
          'message': responseData['message'],
          'data': responseData['data'],
        };
      } else {
        return {
          'success': false,
          'message': responseData['message'] ?? 'Erreur lors de l\'inscription',
        };
      }
    } catch (e) {
      print('Erreur de connexion: $e');
      return {
        'success': false,
        'message': 'Erreur de connexion: $e',
      };
    }
  }

  Future<Map<String, dynamic>> login(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/token/'),
        headers: _headers(),
        body: json.encode({
          'username': username,
          'password': password,
        }),
      );

      final responseData = json.decode(response.body);
      print('Login response: ${response.body}'); // Pour déboguer

      if (response.statusCode == 200) {
        return {
          'success': true,
          'access': responseData['access'],      // Modification ici
          'refresh': responseData['refresh'],    // Et ici
          'message': 'Connexion réussie'
        };
      } else {
        return {
          'success': false,
          'message': responseData['detail'] ?? 'Erreur lors de la connexion',
        };
      }
    } catch (e) {
      print('Erreur login: $e'); // Pour déboguer
      return {
        'success': false,
        'message': 'Erreur de connexion: $e',
      };
    }
  }

  Future<Map<String, dynamic>> search(String query, String token) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/api/search/?q=$query'),
        headers: _headers(token: token),
      );

      final data = json.decode(response.body);

      if (response.statusCode == 200) {
        return {
          'success': true,
          'songs': data['songs'],
          'users': data['users'],
        };
      } else {
        return {
          'success': false,
          'message': data['detail'] ?? 'Erreur lors de la recherche',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Erreur de connexion : $e',
      };
    }
  }

  Future<List<dynamic>> fetchSongs(String accessToken) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/api/songs/'),
        headers: _headers(token: accessToken),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['results'] ?? []; // Change 'songs' to 'results'
      } else {
        print('Erreur serveur: ${response.statusCode}, body: ${response.body}');
        return [];
      }
    } catch (e) {
      print('Erreur fetchSongs: $e');
      return [];
    }
  }

  Future<String?> refreshToken(String refreshToken) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/token/refresh/'),
        headers: _headers(),
        body: jsonEncode({'refresh': refreshToken}),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['access'];
      } else {
        print('Erreur de rafraîchissement de token: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Erreur dans refreshToken: $e');
      return null;
    }
  }
  // ... code ...

  //publier un song appel de l'api
  Future<Map<String, dynamic>> publishSongMultipart(
    String accessToken,
    String title,
    String artist,
    Uint8List audioBytes,
    Uint8List? imageBytes,
    String description,
    String genre,
    String mood,
    String releaseDate,
    {String audioFilename = 'audio.mp3', String imageFilename = 'cover.jpg'}
  ) async {
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl/api/songs/'),
      );

      // Ajout des champs texte
      request.fields['title'] = title;
      request.fields['artist_name'] = artist;
      request.fields['description'] = description;
      request.fields['genre'] = genre;
      request.fields['mood'] = mood;
      request.fields['release_date'] = releaseDate;

      // Ajout du fichier audio
      request.files.add(http.MultipartFile.fromBytes(
        'audio_file',
        audioBytes,
        filename: audioFilename,
      ));
      if (imageBytes != null) {
        request.files.add(http.MultipartFile.fromBytes(
          'cover_image',
          imageBytes,
          filename: imageFilename,
        ));
      }

      // Ajout du header d'authentification
      request.headers['Authorization'] = 'Bearer $accessToken';

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 201) {
        return {
          'success': true,
          'message': 'Musique publiée avec succès',
        };
      } else {
        final data = json.decode(response.body);
        return {
          'success': false,
          'message': data['detail'] ?? 'Erreur lors de la publication',
        };
      }
    } catch (e) {
      print('Erreur de publication: $e');
      return {
        'success': false,
        'message': 'Erreur de connexion: $e',
      };
    }
  }

  //parti like et dislike

  Future<void> likeSong(int songId, String accessToken) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/like/$songId/'),
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        // Mettre à jour l'UI avec le nouveau nombre de likes
        print('Like réussi! Nouveau nombre de likes: ${data['data']['likes']}');
      }
    } catch (e) {
      print('Erreur lors du like: $e');
    }
  }

  Future<void> dislikeSong(int songId, String accessToken) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/dislike/$songId/'),
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        // Mettre à jour l'UI avec le nouveau nombre de dislikes
        print('Dislike réussi! Nouveau nombre de dislikes: ${data['data']['dislikes']}');
      }
    } catch (e) {
      print('Erreur lors du dislike: $e');
    }
  }
}
