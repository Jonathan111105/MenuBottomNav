import 'package:flutter/material.dart';
import 'package:menubottomnav/pages/home.dart';
import 'package:menubottomnav/pages/school.dart';
import 'package:menubottomnav/pages/business.dart';
import 'package:menubottomnav/pages/contability.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _paginaActual = 0;

  List<Widget> _paginas = [ Home(), School(), Business(), Contability() ];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Menú inferior'),
        ),
        body: _paginas[_paginaActual],
        bottomNavigationBar: BottomNavigationBar(
          onTap: (int index) {
            setState(() {
              _paginaActual = index;
            });
          },
          currentIndex: _paginaActual,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Inicio',
              backgroundColor: Colors.blue
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.school),
              label: 'Escuela',
              backgroundColor: Colors.green
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.business),
              label: 'Negocios',
              backgroundColor: Colors.orange
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calculate_sharp),
              label: 'Contabilidad',
              backgroundColor: Colors.purple
            ),
          ],
        ),
      ),
    );
  }
}