import 'package:flutter/material.dart';

class CoffeeTile extends StatefulWidget {
  final String coffeeName;
  final String imgPath;
  final String price;

  CoffeeTile({required this.coffeeName, required this.imgPath, required this.price});

  @override
  State<CoffeeTile> createState() => _CoffeeTileState();
}

class _CoffeeTileState extends State<CoffeeTile> {

  @override
  Widget build(BuildContext context) {
    return   SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black54,
          ),
          width: 200,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(borderRadius: BorderRadius.circular(10),
                  child: Image.asset('assets/${widget.imgPath}'),
                ),
                Text(widget.coffeeName,style: const TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
                Text('with extra heavy cream',style: TextStyle(fontSize: 15,color: Colors.grey[500]),),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween ,
                  children: [
                    Text('\$ ${widget.price}'),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child: const Icon(Icons.add,),
                    )
                  ],
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}
