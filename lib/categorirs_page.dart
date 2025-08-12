import 'package:flutter/material.dart';
import 'data.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    List ctg = ["Hoodies", "Accessories", "Shorts", "Shoes", "Bags"];
    List img = ["hodie.png", "acc.png", "short.png", "sho.png", "bags.jpg"];
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 24),
          child: Image.asset("assets/Frame 17.png", height: 40, width: 40),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 24, bottom: 38),
            child: Text(
              "Shop By Categories",
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 24),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemBuilder: (BuildContext context, int index) {
                return Padding(
                  padding: const EdgeInsets.only(
                    left: 24,
                    bottom: 4,
                    top: 4,
                    right: 24,
                  ),
                  child: ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    tileColor: Colors.grey[100],
                    leading:  Padding(
                      padding: const EdgeInsets.only(top: 4.0,bottom: 4.0),
                      child: CircleAvatar(
                        radius: 22,
                        foregroundImage: AssetImage(
                          'assets/images/${category[index]["image"]}',
                        ),
                      ),
                    ),
                    title: Text(category[index]["name"]!),
                  ),
                );
              },
              itemCount: ctg.length,
            ),
          ),
        ],
      ),
    );
  }
}
