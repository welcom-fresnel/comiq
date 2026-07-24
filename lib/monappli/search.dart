import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() {
    return HomePageState();
  }
}

class HomePageState extends State<HomePage> {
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
                //Navigator.pushNamed(context, '/');
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20,),
            recherche,
            ligne,
            SizedBox(height: 20,),
            listeArtiste
            //ajout ees widget
          ],
        ),
      ),
    );
  }
}
//widget de recherche
Widget recherche = Container(
  padding: const EdgeInsets.all(10),
  child: TextFormField(
    decoration: InputDecoration(
      labelText: "Recherche",
      labelStyle: const TextStyle(
        color: Colors.blueGrey,
        fontWeight: FontWeight.bold,
        fontSize: 20,
      ),
      hintText: "Saisir le nom",
      filled: true,
      suffixIcon: const Icon(Icons.search, color: Colors.blueGrey),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),
  ),
);
//widget de la ligne
Widget ligne = Container(
  padding: const EdgeInsets.all(10),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      const Text("Recent "),
      const Text("Clear"),
    ],
  ),
);

//widget de la liste des artiste
Widget listeArtiste = Container(
  padding: const EdgeInsets.all(10),
  height: 400, // Définir une hauteur fixe
  child: ListView.builder(
    itemCount: 10,
    itemBuilder: (context, index) {
      return ListTile(
        title: Text("Artiste $index"),
        subtitle: Text("Description de l'artiste $index"),
        leading: CircleAvatar(
          backgroundImage: AssetImage("assets/image/ninho.jpg"),
        ),
      );
    },
  ),
);
