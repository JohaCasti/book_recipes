import 'package:flutter/material.dart';
import 'package:libro_recetas/screens/home_screen.dart';

// void main() {
//   runApp(const MyApp());
// }

void main() => runApp(const MyApp());

// fstless -> crear clase stend y override
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // @override
  // Widget build(BuildContext context) {
  //   return MaterialApp(
  //     title: 'Mi primera app',
  //     home: Container(
  //       child: const Text('hola mundo!!'),
  //     ),
  //   );
  // } esta es una forma pero deprecada por el container ya no es necesaria
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi primera app',
      home: RecetasBook(),
    );
  }
}

class RecetasBook extends StatelessWidget {
  const RecetasBook({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // cantidad de pestañas que se van a mostrar
      child: Scaffold(
        // en este caso este wigdet es una hoja en blanco para entenderla
        appBar: AppBar(
          backgroundColor: Colors.orange,
          title: const Text(
            'Libro de Recetas',
            style: TextStyle(color: Colors.white),
          ),
          bottom: TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: const Color.fromARGB(255, 255, 123, 0),
            tabs: [Tab(icon: Icon(Icons.home), text: 'Home')],
          ),
        ),
        // body: HomeScreen(),-- este se usa si solo fuera una vista pero necesitamos in listado de vistas
        body: TabBarView(children: [HomeScreen()]),
      ),
    );
  }
}
