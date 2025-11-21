import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundImage: AssetImage("assets/image/catker.jpeg"),
                  ),

                  SizedBox(width: 10),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Halo!",
                        style: TextStyle(fontSize: 14),
                      ),
                      Text(
                        "Nisam",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),

                  Spacer(),

                  // Kotak icon lonceng
                  Container(
                    padding: EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.notifications_none,
                      size: 22,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10,),
              Container(
                width: double.infinity,
                height: 350,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Stack(
                    children: [
                      Positioned.fill(
                      child: Image.asset(
                        "assets/image/banner.jpeg",
                        fit: BoxFit.cover,
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 12),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Save 25% Today!",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),

                              SizedBox(height: 6),

                              Text(
                                "Exclusive discounts\non home service",
                                style: TextStyle(
                                  fontSize: 20,
                                  height: 1.2,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white70,
                                ),
                              ),

                              SizedBox(height: 16),

                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  gradient: LinearGradient(
                                    colors: [
                                      Color.fromARGB(255, 48, 90, 225),
                                      Color.fromARGB(255, 198, 225, 255),
                                    ],
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.calendar_month, color: Colors.white, size: 18),
                                    SizedBox(width: 6),
                                    Text(
                                      "Book Now",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      )

                    )



                    ],
                  ),
                ),
                ),
                SizedBox(height: 20,),
                Row(
                  children: [
                    Text("Most Booked Service", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),),
                    Spacer(),
                    Text("View All", style: TextStyle(fontSize: 12, color: Colors.grey),),
                  ],
                ),
                SizedBox(height: 20,),
                Column(
                  children: [
                    SizedBox(height: 20),
                    buildServiceGrid(),
                  ],
                ),

              

            ],
          ),
      ),
    );
  }
}


Widget buildServiceGrid() {
  final services = [
    {"icon": "assets/image/creativity.png", "name": "Plumber"},
    {"icon": "assets/image/creativity (1).png", "name": "Electrician"},
    {"icon": "assets/image/creativity (2).png", "name": "Carpenter"},
    {"icon": "assets/image/creativity (3).png", "name": "Painter"},
    {"icon": "assets/image/creativity.png", "name": "Mason"},
    {"icon": "assets/image/creativity (1).png", "name": "Welder"},
    {"icon": "assets/image/creativity (2).png", "name": "Roofer"},
    {"icon": "assets/image/creativity (3).png", "name": "More"},
  ];

  return GridView.builder(
    padding: EdgeInsets.only(top:10),
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    itemCount: services.length,
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 4,
      childAspectRatio: 0.85,
      crossAxisSpacing: 14,
      mainAxisSpacing: 14,
    ),
    itemBuilder: (context, index) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Image.asset(
              services[index]["icon"]!,
              width: 32,
              height: 32,
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(height: 6),
          Text(
            services[index]["name"]!,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      );
    },
  );
}
