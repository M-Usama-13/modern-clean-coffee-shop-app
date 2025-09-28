import 'package:coffee_ui/utils/text_list.dart';
import 'package:coffee_ui/utils/tile.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List coffeeTypes = [
    ['Cappuccino',true],
    ['Dark',false],
    ['Latte',false],
    ['Tea',false]
  ];
  void coffeeTypeSelected(int index){
    setState((){
      for(int i = 0 ; i<coffeeTypes.length; i++){
        coffeeTypes[i][1] = false;
      }
      coffeeTypes[index][1] = true;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.grey[900],
        leading: const Icon(Icons.menu),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
                onPressed: (){}, icon: const Icon(Icons.person),
            ),
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(' Find the best coffee in town',
            style: GoogleFonts.bebasNeue(
              fontSize: 50,)
            ),
          ),
          const SizedBox(height: 25,),
           Padding(
             padding: const EdgeInsets.symmetric(horizontal: 20.0),
             child: TextField(
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                    color: Colors.grey,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                focusedBorder:OutlineInputBorder(
                  borderSide: const BorderSide(
                    color: Colors.grey,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                hintText: 'find your coffee'
             ),
          ),
           ),
          const SizedBox(height: 25),
         Container(
           height: 40,
           child: ListView.builder(
             scrollDirection: Axis.horizontal,
               itemCount: coffeeTypes.length,
               itemBuilder: (context,index){
                  return TextTile(
                     child: coffeeTypes[index][0],
                     isSelected: coffeeTypes[index][1],
                     onTap: (){
                       coffeeTypeSelected(index);
                     }
                     );
               }
           ),
         ),
          //horizontal list view
          Expanded(
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  CoffeeTile(coffeeName: 'Cappuccino',imgPath: 'nathan.jpg',price: '5.00'),
                  CoffeeTile(coffeeName: 'Latte',imgPath: 'nathan-dumlao.jpg',price: '4.50'),
                  CoffeeTile(coffeeName: 'Dark',imgPath: 'engin-akyurt.jpg',price: '4.00'),
                ],
              ))
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(

        backgroundColor: Colors.transparent,
        selectedItemColor: Colors.orange,
        items:const [
          BottomNavigationBarItem(icon: Icon(Icons.home),
            label: ''
          ),
          BottomNavigationBarItem(icon: Icon(Icons.favorite),
            label: ''
          ),

          BottomNavigationBarItem(icon: Icon(Icons.account_circle_sharp),
          label: '')
        ],
      ),
    );
  }
}
