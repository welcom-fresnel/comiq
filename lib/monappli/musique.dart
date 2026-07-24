import 'package:flutter/material.dart';

class MusiquePage extends StatefulWidget {
  const MusiquePage({super.key});

  @override
  State<MusiquePage> createState() {
    return MusiquePageState();
  }
}

class MusiquePageState extends State<MusiquePage> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ListTile(
            title: const Text(
              "Nouveau son",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.blueGrey),
            ),
            subtitle: const Text("Publier un nouveau son"),
            leading: const Icon(Icons.add_circle),
            trailing: const Icon(Icons.arrow_forward_ios),
            iconColor: Colors.blueGrey,
            tileColor: Colors.white70,
            onTap: () {
              // Navigator.pushNamed(context, '/home');
            },
          ),
          const SizedBox(height: 20),
          ListTile(
            title: const Text(
              "Mes sons",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.blueGrey),
            ),
            tileColor: Colors.white70,
            subtitle: const Text("Afficher mes sons"),
            leading: const Icon(Icons.music_note),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigator.pushNamed(context, '/home');
            },
          ),
          const SizedBox(height: 20),
          ListTile(
            title: const Text(
              "Mes playlists",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,color: Colors.blueGrey),
            ),
            tileColor: Colors.white70,
            subtitle: const Text("Afficher mes playlists"),
            leading: const Icon(Icons.playlist_play),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigator.pushNamed(context, '/home');
            },
          ),
          const SizedBox(height: 20),
          ListTile(
            title: const Text(
              "Mes artistes",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.blueGrey),
            ),
            tileColor: Colors.white70,
            subtitle: const Text("Afficher mes artistes"),
            leading: const Icon(Icons.person),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigator.pushNamed(context, '/home');
            },
          ),
          const SizedBox(height: 20),
          ListTile(
            title: const Text(
              "Mes albums",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.blueGrey),
            ),
            tileColor: Colors.white70,
            subtitle: const Text("Afficher mes albums"),
            leading: const Icon(Icons.album),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigator.pushNamed(context, '/home');
            },
          ),
          const SizedBox(height: 20),
          ListTile(
            title: const Text(
              "Mes favoris",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,  color: Colors.blueGrey),
            ),
            tileColor: Colors.white70,
            subtitle: const Text("Afficher mes favoris"),
            leading: const Icon(Icons.favorite),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigator.pushNamed(context, '/home');
            },
          ),
          const SizedBox(height: 20),
          ListTile(
            title: const Text(
              "Mes téléchargements",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blueGrey),
            ),
            subtitle: const Text("Afficher mes téléchargements"),
            tileColor: Colors.white70,
            leading: const Icon(Icons.download),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigator.pushNamed(context, '/home');
            },
          ),
          const SizedBox(height: 20),
          ListTile(
            title: const Text(
              "Mes playlists",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.blueGrey),
            ),
            subtitle: const Text("Afficher mes playlists"),
            tileColor: Colors.white70,
            leading: const Icon(Icons.playlist_play),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigator.pushNamed(context, '/home');
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
