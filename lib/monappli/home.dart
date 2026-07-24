import 'package:flutter/material.dart';
import 'package:comiq/monappli/musique.dart';
import 'package:comiq/monappli/home_accueil.dart';
import 'package:comiq/monappli/recherche.dart';
import 'package:comiq/monappli/parametre.dart';



class HomePage extends StatefulWidget {
  final String accessToken;
  const HomePage({super.key, required this.accessToken});
  @override
  State<HomePage> createState() {
    return HomePageState();
  }
}

class HomePageState extends State<HomePage> {
  
  late final List<Widget> _page;
  int pageindex = 0;

  @override
  void initState() {
    super.initState();
    _page = [
      HomePageAccueil(accessToken: widget.accessToken),
      MusiquePage(),
      RecherchePage(),
      ParametrePage(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Comiq"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              child: Center(
                child: Text(
                  "Comiq",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            ListTile(
              title: const Text("Profile"),
              subtitle: const Text("Modifier le profile"),
              leading: const Icon(Icons.person),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                //Navigator.pushNamed(context, '/home');
              },
            ),
            ListTile(
              title: const Text("Parametre"),
              subtitle: const Text("Modifier le parametre"),
              leading: const Icon(Icons.settings),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                //Navigator.pushNamed(context, '/');
              },
            ),

            ListTile(
              title: const Text("Aide"),
              subtitle: const Text("Comment utiliser l'application"),
              leading: const Icon(Icons.help),
              trailing: const Icon(Icons.question_mark_rounded),
              onTap: () {
                //Navigator.pushNamed(context, '/singup');
              },
            ),

            ListTile(
              title: const Text("Deconnexion"),
              subtitle: const Text("Se deconnecter"),
              leading: const Icon(Icons.logout),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pushNamed(context, '/');
              },
            ),
          ],
        ),
      ),

      body: _page[pageindex], // Affiche la page sélectionnée

      //boutton 
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          setState(() {
            pageindex = index;
          });
        },
        selectedIndex: pageindex,
        backgroundColor: Colors.white,
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home, color: Colors.blueGrey),
            label: "Accueil",
          ),
          NavigationDestination(
            icon: Icon(Icons.library_music_outlined, color: Colors.blueGrey),
            label: "Musique",
          ),
          NavigationDestination(
            icon: Icon(Icons.search, color: Colors.blueGrey,),
            label: "Recherche",
          ),
          NavigationDestination(
            icon: Icon(Icons.settings),
            label: "Parametre",
          ),
        ],),
    );
  }
}
