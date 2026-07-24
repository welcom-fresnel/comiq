import 'package:flutter/material.dart';
import 'package:comiq/monappli/auth_service.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:comiq/monappli/publier_musique.dart';
import 'package:comiq/monappli/song.dart'; // Ajout de l'import Song
// Ajoute cet import

class HomePageAccueil extends StatefulWidget {
  final String accessToken;
  const HomePageAccueil({super.key, required this.accessToken});

  @override
  State<HomePageAccueil> createState() => HomePageAccueilState();
}

class HomePageAccueilState extends State<HomePageAccueil> {
  final AudioPlayer audioPlayer = AudioPlayer();
  String? currentPlayingId;
  bool isLiked = false;
  void toggleLike(){
    setState(() {
      isLiked = !isLiked;
    });
  }

  @override
  void dispose() {
    audioPlayer.dispose();
    super.dispose();
  }

  Future<void> playMusic(String url, String songId) async {
    if (currentPlayingId == songId) {
      await audioPlayer.pause();
      setState(() => currentPlayingId = null);
    } else {
      await audioPlayer.play(UrlSource('${AuthService.baseUrl}$url'));
      setState(() => currentPlayingId = songId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final accessToken = widget.accessToken;
    return Scaffold(
      body: Column(
        children: [
          // Barre de recherche en haut
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Rechercher album, song...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
          ),

          // Contenu principal
          Expanded(
            child: FutureBuilder<List<dynamic>>(
              future: AuthService().fetchSongs(widget.accessToken),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  // TRANSFORMATION : on convertit la liste de Map en liste de Song
                  final songs = snapshot.data!.map((json) => Song.fromJson(json)).toList();
                  return SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Section Now Playing
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Entrain de jouer',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 16),
                              if (songs.isNotEmpty)
                                Container(
                                  height: 200,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        '${AuthService.baseUrl}${songs[0].coverImage}',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),

                        // Section Recently Played
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Recement écouter',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 16),
                              Container(
                                height: 200,
                                child: ListView.builder(
                                  scrollDirection: Axis.vertical,
                                  itemCount: songs.length,
                                  itemBuilder: (context, index) {
                                    final song = songs[index]; // song est un Song
                                    final songId = song.id.toString();
                                    return Padding(
                                      padding: const EdgeInsets.only(right: 16),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            width: 150,
                                            height: 150,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(20),
                                              image: DecorationImage(
                                                image: NetworkImage(
                                                  '${AuthService.baseUrl}${song.coverImage}', // à adapter si besoin
                                                ),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                            child: Center(
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                children: [
                                                  IconButton(
                                                    icon: Icon(
                                                      currentPlayingId == songId 
                                                        ? Icons.pause_circle
                                                        : Icons.play_circle,
                                                      size: 50,
                                                      color: Colors.white,
                                                    ),
                                                    onPressed: () => playMusic(song.audioFile, songId), // à adapter si besoin
                                                  ),
                                                  SizedBox(width: 1,),
                                                  IconButton(
                                                    onPressed: (){
                                                      //action pour mettre le song en boucle
                                                      
                                                    }, 
                                                    icon: Icon(Icons.repeat)),
                                                  SizedBox(width: 1,),
                                                  IconButton(
                                                    icon: Icon(
                                                      Icons.thumb_up,
                                                      color: song.isLikedByUser ? Colors.blue : Colors.grey,
                                                    ),
                                                    onPressed: () async {
                                                      final authService = AuthService();
                                                      await authService.likeSong(song.id, accessToken);

                                                      setState(() {
                                                        song.isLikedByUser = true;
                                                        song.likes += 1;
                                                      });
                                                    },
                                                  ),
                                                ],
                                              )
                                            ),
                                          ),
                                          //affichage de la barre qui montre l'évolution de la musique
                                          
                                          SizedBox(height: 8),
                                          Text(
                                            song.title,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            song.artistName,
                                            style: TextStyle(
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                } else if (snapshot.hasError) {
                  return Center(child: Text('Erreur: ${snapshot.error}'));
                }
                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
        ],
      ),
      //parti du bouton qui permet de publier une musique
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Publier_Musique(accessToken: widget.accessToken),
            ),
          );
        },
        backgroundColor: Colors.black54,
        child: Icon(Icons.add, color: Colors.white30,),
      ),
    );
  }
}