import 'package:flutter/material.dart';
import 'map_screen.dart';
import 'crud_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Início')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              child: Text('Menu', style: TextStyle(color: Colors.white, fontSize: 24)),
              decoration: BoxDecoration(color: Colors.blue),
            ),
            ListTile(
              leading: Icon(Icons.map),
              title: Text('Mapa'),
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => MapScreen()));
              },
            ),
            ListTile(
              leading: Icon(Icons.list),
              title: Text('CRUD'),
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => CrudScreen()));
              },
            ),
          ],
        ),
      ),
      body: Center(child: Text('Bem-vindo à Tela Inicial!')),
    );
  }
}
