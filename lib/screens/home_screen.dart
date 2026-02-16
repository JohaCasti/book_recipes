import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: <Widget>[
          Text('Recetas Colombianas'),
          _RecipesCard(context),
          _RecipesCard(context),
        ],
      ),
    );
  }

  Widget _RecipesCard(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 125,
        child: Card(
          child: Row(
            children: <Widget>[
              Container(
                width: 100,
                height: 130,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  // child: Image.asset( asset para la iamgenes en carpeta
                  //   'assets/images/bandeja_paisa.jpg',
                  //   fit: BoxFit.cover,
                  child: Image.network(
                    'https://cdn.colombia.com/gastronomia/2011/08/02/bandeja-paisa-1616.gif',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(width: 26),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Bandeja paisa',
                    style: TextStyle(fontSize: 18, fontFamily: 'Quicksand'),
                  ),
                  SizedBox(height: 3),
                  Container(width: 90, height: 2, color: Colors.orange),
                  SizedBox(height: 5),
                  Text(
                    'Johan h. Castillo',
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: 'Quicksand',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 1),
                  Text(
                    'Medellin, Manizales',
                    style: TextStyle(fontSize: 16, fontFamily: 'Quicksand'),
                  ),
                  SizedBox(height: 4),
                  Container(width: 250, height: 2, color: Colors.orange),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
