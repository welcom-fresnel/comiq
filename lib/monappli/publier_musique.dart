import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:comiq/monappli/auth_service.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'dart:convert'; // Added for json.decode

class Publier_Musique extends StatefulWidget {
  final String accessToken;
  const Publier_Musique({super.key, required this.accessToken});

  @override
  State<Publier_Musique> createState() => _PublierMusiqueState();
}

class _PublierMusiqueState extends State<Publier_Musique> {
  final TextEditingController _titreController = TextEditingController();
  final TextEditingController _artisteController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _genreController = TextEditingController();
  final TextEditingController _moodController = TextEditingController();
  String? _selectedAudioPath;
  String? _selectedImagePath;
  Uint8List? _selectedAudioBytes;
  Uint8List? _selectedImageBytes;
  bool _isLoading = false;
  bool get isWeb => kIsWeb; // Importe 'package:flutter/foundation.dart'

  @override
  void dispose() {
    _titreController.dispose();
    _artisteController.dispose();
    _descriptionController.dispose();
    _genreController.dispose();
    _moodController.dispose();
    super.dispose();
  }

  Future<void> _selectAudio() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.audio,
        allowMultiple: false,
        withData: true,
      );

      if (result != null) {
        setState(() {
          if (isWeb) {
            _selectedAudioBytes = result.files.single.bytes;
            _selectedAudioPath = result.files.single.name;
          } else {
            _selectedAudioPath = result.files.single.path;
          }
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors de la sélection: $e')),
      );
    }
  }

  Future<void> _selectCoverImage() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: false,
        withData: true,
      );

      if (result != null) {
        setState(() {
          if (isWeb) {
            _selectedImageBytes = result.files.single.bytes;
            _selectedImagePath = result.files.single.name;
          } else {
            _selectedImagePath = result.files.single.path;
          }
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors de la sélection: $e')),
      );
    }
  }

  Future<void> publierMusique() async {
    if (_titreController.text.isEmpty || 
        _artisteController.text.isEmpty ||
        _descriptionController.text.isEmpty ||
        _genreController.text.isEmpty ||
        _moodController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Veuillez remplir tous les champs')),
      );
      return;
    }

    if (_selectedAudioPath == null || _selectedImagePath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Veuillez sélectionner un fichier audio et une image')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final audioBytes = isWeb 
          ? _selectedAudioBytes!
          : await File(_selectedAudioPath!).readAsBytes();
      
      final imageBytes = isWeb
          ? _selectedImageBytes!
          : await File(_selectedImagePath!).readAsBytes();

      final authService = AuthService();
      final response = await authService.publishSongMultipart(
        widget.accessToken,
        _titreController.text,
        _artisteController.text,
        audioBytes,
        imageBytes,
        _descriptionController.text,
        _genreController.text,
        _moodController.text,
        DateTime.now().toIso8601String(),
        audioFilename: _selectedAudioPath?.split('/').last ?? 'audio.mp3',
        imageFilename: _selectedImagePath?.split('/').last ?? 'cover.jpg',
      );

      if (response['success']) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Musique publiée avec succès!')),
        );
        Navigator.pop(context);
      } else {
        throw Exception(response['message']);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors de la publication: $e')),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Publier une Musique'),
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image de couverture
            GestureDetector(
              onTap: _selectCoverImage,
              child: Container(
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(12),
                  image: _selectedImagePath != null
                    ? DecorationImage(
                        image: FileImage(File(_selectedImagePath!)),
                        fit: BoxFit.cover,
                      )
                    : null,
                ),
                child: _selectedImagePath == null
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_photo_alternate, size: 50, color: Colors.grey),
                        Text('Ajouter une image de couverture'),
                      ],
                    )
                  : null,
              ),
            ),
            SizedBox(height: 20),

            // Champs de texte
            TextField(
              controller: _titreController,
              decoration: InputDecoration(
                labelText: 'Titre de la Musique',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
            SizedBox(height: 16),

            TextField(
              controller: _artisteController,
              decoration: InputDecoration(
                labelText: 'Artiste',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
            SizedBox(height: 16),

            TextField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
            SizedBox(height: 16),

            TextField(
              controller: _genreController,
              decoration: InputDecoration(
                labelText: 'Genre musical',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
            SizedBox(height: 16),

            TextField(
              controller: _moodController,
              decoration: InputDecoration(
                labelText: 'Ambiance',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
            SizedBox(height: 20),

            // Sélection du fichier audio
            ElevatedButton.icon(
              onPressed: _selectAudio,
              icon: Icon(Icons.audio_file),
              label: Text(_selectedAudioPath != null 
                ? 'Fichier sélectionné: ${_selectedAudioPath!.split('/').last}'
                : 'Sélectionner un fichier audio'
              ),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.grey[800],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 30),

            // Bouton de publication
            ElevatedButton(
              onPressed: _isLoading ? null : publierMusique,
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _isLoading
                ? CircularProgressIndicator(color: Colors.white)
                : Text('Publier'),
            ),
          ],
        ),
      ),
    );
  }
}


