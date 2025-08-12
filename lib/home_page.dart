import 'data.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Image.asset(
                "assets/icons/home2.png",
                color: Colors.deepPurple[500],
                height: 24,
                width: 24,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Image.asset(
                "assets/icons/notificationbing.png",
                height: 24,
                width: 24,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Image.asset(
                "assets/icons/receipt1.png",
                height: 24,
                width: 24,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Image.asset(
                "assets/icons/profile.png",
                height: 24,
                width: 24,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 63.0, left: 10,right: 10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    radius: 22,
                    foregroundImage: AssetImage("assets/images/acconut.png"),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 12,
                            right: 14,
                            bottom: 12,
                            left: 14,
                          ),
                          child: Text(
                            'Men',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.arrow_drop_down,
                          size: 20,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ),
                  Image.asset("assets/Frame 32.png", height: 40, width: 40),
                ],
              ),
              SizedBox(height: 20),
              Container(
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 19),
                  child: Row(
                    children: [
                      Image.asset(
                        "assets/searchnormal1.png",
                        width: 16,
                        height: 16,
                      ),
                      SizedBox(width: 19),
                      Text("Search", style: TextStyle(fontSize: 14)),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Categories",
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  Text("See All"),
                ],
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 90,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Container(
                      
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 28,
                            foregroundImage: AssetImage(
                              'assets/images/${category[index]["image"]}',
                            ),
                          ),
                          Text(category[index]["name"]!),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (_, __) => const SizedBox(width: 16),
                  itemCount: category.length,
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Top Selling",
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  Text("See All"),
                ],
              ),
              SizedBox(height: 20),

              SizedBox(
                height: 281,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey[100],
                      ),
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              Image.asset(
                                "assets/top_selling/${topselling[index]["image"]}",
                                height: 220,
                                width: 159,
                              ),
                              Positioned(
                                child: Image.asset("assets/fav-icon.png"),
                                right: 10,
                                top: 10,
                              ),
                            ],
                          ),
                          Text("${topselling[index]["name"]}"),
                          Row(mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "\$${topselling[index]["price"]}",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              SizedBox(width: 5),
                              Text(
                                (topselling[index]["MRP"] ?? '').isNotEmpty
                                    ? "\$${topselling[index]["MRP"]}"
                                    : '',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemCount: topselling.length,
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "New In",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Colors.purple,
                    ),
                  ),
                  Text("See All"),
                ],
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 281,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey[100],
                      ),
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              Image.asset(
                                "assets/new_arrivals/${NewArrival[index]["image"]}",
                                height: 220,
                                width: 159,
                              ),
                              Positioned(
                                child: Image.asset("assets/fav-icon.png"),
                                right: 10,
                                top: 10,
                              ),
                            ],
                          ),
                          Text("${topselling[index]["name"]}"),
                          Row(
                            children: [
                              Text(
                                "\$${topselling[index]["price"]}",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              SizedBox(width: 5),
                              Text(
                                (topselling[index]["MRP"] ?? '').isNotEmpty
                                    ? "\$${topselling[index]["MRP"]}"
                                    : '',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemCount: topselling.length,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
