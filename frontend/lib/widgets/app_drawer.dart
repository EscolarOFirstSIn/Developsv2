import 'package:flutter/material.dart';

import '../screens/home_page.dart';
import '../screens/profile_page.dart';
import '../screens/friends_page.dart';
import '../screens/settings_page.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  void navigateTo(BuildContext context, String section) {
    Navigator.pop(context);

    if (section == "Inicio") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const HomePage(),
        ),
      );
    }

    if (section == "Perfil") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const ProfilePage(),
        ),
      );
    }

    if (section == "Amigos") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const FriendsPage(),
        ),
      );
    }

    if (section == "Configuración") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const SettingsPage(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Text(
              "Menú",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
              ),
            ),
          ),

          ListTile(
            title: const Text("Inicio"),
            onTap: () => navigateTo(context, "Inicio"),
          ),

          ListTile(
            title: const Text("Perfil"),
            onTap: () => navigateTo(context, "Perfil"),
          ),

          ListTile(
            title: const Text("Amigos"),
            onTap: () => navigateTo(context, "Amigos"),
          ),

          ListTile(
            title: const Text("Configuración"),
            onTap: () => navigateTo(context, "Configuración"),
          ),
        ],
      ),
    );
  }
}