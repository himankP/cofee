import 'package:coffee/util/coffee-types.dart';
import 'package:coffee/util/coffee_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //list of coffee types
  final List coffeeType = ([
    //["coffee type", isSelected]
    ["cappucino", true],
    ["latte", false],
    ["black", false],
    ["tea", false],
  ]);

  //user tapped on coffee types
  void coffeeTypeSelected(int index) {
    setState(() {
      //this for loop mahes every selection false
      for (int i = 0; i < coffeeType.length; i++) {
        coffeeType[i][1] = false;
      }
      coffeeType[index][1] = true;

      for (int i = 0; i < coffeeType.length; i++) {
        if (i != index) {
          coffeeType[i][1] = false;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: Icon(Icons.menu),
        actions: [
          Icon(Icons.person),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 25.0), child: Icon(Icons.person)),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorite"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),

      body: Column(
        children: [
          //find the best coffee for you
          Text("Find the best coffee for you", style: GoogleFonts.bebasNeue(fontSize: 56)),

          //search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: TextField(
              decoration: InputDecoration(
                prefix: Icon(Icons.search, color: Colors.orange),
                hintText: "Find your coffee",
                focusedBorder: OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey.shade600)),
              ),
            ),
          ),

          SizedBox(height: 25),
          //horizontal listview of coffee types
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: coffeeType.length,
              itemBuilder: (context, index) {
                return CoffeeTypes(
                  coffeeType: coffeeType[index][0],
                  isSelected: coffeeType[index][1],
                  onTap: () {
                    coffeeTypeSelected(index);
                  },
                );
              },
            ),
          ),

          //horizontal listview of coffee tile
          Expanded(
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                coffeetile(coffeeImagePath: 'image/image1.jpg', coffeeName: 'latte', coffeePrice: '4.20'),
                coffeetile(coffeeImagePath: 'image/image2.jpg', coffeeName: 'cappucino', coffeePrice: '4.10'),
                coffeetile(coffeeImagePath: 'image/image3.jpg', coffeeName: 'black', coffeePrice: '4.60'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
