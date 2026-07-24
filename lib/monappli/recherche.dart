import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:comiq/monappli/auth_service.dart';


class RecherchePage extends StatefulWidget {
  const RecherchePage({super.key});

  @override
  _RecherchePageState createState() => _RecherchePageState();
}

class _RecherchePageState extends State<RecherchePage> {
  final TextEditingController searchController = TextEditingController();
  bool _isLoading = false;
  List<dynamic> songs = [];
  List<dynamic> users = [];

  void performSearch() async {
    setState(() {
      _isLoading = true;
    });

    // Remplacez par le token de l'utilisateur connecté
    final token = "votre_token_utilisateur";

    final response = await AuthService().search(searchController.text, token);

    setState(() {
      _isLoading = false;
    });

    if (response['success']) {
      setState(() {
        songs = response['songs'];
        users = response['users'];
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(response['message'])),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Recherche"),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                labelText: "Rechercher",
                border: OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: Icon(Icons.search),
                  onPressed: performSearch,
                ),
              ),
            ),
            const SizedBox(height: 20),
            _isLoading
                ? CircularProgressIndicator()
                : Expanded(
                    child: ListView(
                      children: [
                        if (songs.isNotEmpty) ...[
                          const Text(
                            "Chansons",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          ...songs.map((song) => ListTile(
                                title: Text(song['title']),
                                subtitle: Text(song['artist_name']),
                              )),
                        ],
                        if (users.isNotEmpty) ...[
                          const Text(
                            "Utilisateurs",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          ...users.map((user) => ListTile(
                                title: Text(user['username']),
                                subtitle: Text(user['email']),
                              )),
                        ],
                      ],
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}