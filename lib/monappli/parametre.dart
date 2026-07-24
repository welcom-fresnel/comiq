import 'package:flutter/material.dart';

class ParametrePage extends StatefulWidget {
  const ParametrePage({super.key});

  @override
  State<ParametrePage> createState() {
    return ParametrePageState();
  }
}

class ParametrePageState extends State<ParametrePage> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          ListTile(
            title: const Text("Changer de langue"),
            subtitle: const Text("Modifier la langue de l'application"),
            leading: const Icon(Icons.language),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              //Navigator.pushNamed(context, '/');
            },
          ),
          ListTile(
            title: const Text("Changer de mot de passe"),
            subtitle: const Text("Modifier le mot de passe"),
            leading: const Icon(Icons.lock),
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
            subtitle: const Text("Se deconnecter de l'application"),
            leading: const Icon(Icons.logout),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              //Navigator.pushNamed(context, '/singup');
            },
          ),
          ListTile(
            title: const Text("Supprimer le compte"),
            subtitle: const Text("Supprimer le compte de l'application"),
            leading: const Icon(Icons.delete),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              //Navigator.pushNamed(context, '/singup');
            },
          ),
          ListTile(
            title: const Text("A propos"),
            subtitle: const Text("A propos de l'application"),
            leading: const Icon(Icons.info),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              //Navigator.pushNamed(context, '/singup');
            },
          ),
          ListTile(
            title: const Text("Contact"),
            subtitle: const Text("Contacter le support"),
            leading: const Icon(Icons.contact_mail),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              //Navigator.pushNamed(context, '/singup');
            },
          ),
          ListTile(
            title: const Text("Politique de confidentialité"),
            subtitle: const Text("Lire la politique de confidentialité"),
            leading: const Icon(Icons.privacy_tip),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              //Navigator.pushNamed(context, '/singup');
            },
          ),
          ListTile(
            title: const Text("Conditions d'utilisation"),
            subtitle: const Text("Lire les conditions d'utilisation"),
            leading: const Icon(Icons.article),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              //Navigator.pushNamed(context, '/singup');
            },
          ),
          ListTile(
            title: const Text("Version de l'application"),
            subtitle: const Text("Version 1.0.0"),
            leading: const Icon(Icons.info_outline),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              //Navigator.pushNamed(context, '/singup');
            },
          ),
          ListTile(
            title: const Text("Partager l'application"),
            subtitle: const Text("Partager l'application avec vos amis"),
            leading: const Icon(Icons.share),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              //Navigator.pushNamed(context, '/singup');
            },
          ),
          ListTile(
            title: const Text("Mettre à jour l'application"),
            subtitle: const Text("Mettre à jour l'application vers la dernière version"),
            leading: const Icon(Icons.update),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              //Navigator.pushNamed(context, '/singup');
            },
          )

        ],
      ),
    );
  }
}
