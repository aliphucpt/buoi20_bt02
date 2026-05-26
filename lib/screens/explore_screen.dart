import 'package:flutter/material.dart';
import '../widgets/explore_card.dart';
import 'home_screen.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0D3B53),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [

              //////////////////////////////////////////////////////
              /// HEADER
              //////////////////////////////////////////////////////

              Row(
                children: [

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [

                      Text(
                        "Explore",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 5),

                      Text(
                        "Find products easier here",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              //////////////////////////////////////////////////////
              /// LIST
              //////////////////////////////////////////////////////

              Expanded(
                child: ListView(
                  children: [

                    GestureDetector(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const HomeScreen(),
                          ),
                        );
                      },

                      child: const ExploreCard(
                        title: "Lamp",

                        image:
                        "https://images.unsplash.com/photo-1505693416388-ac5ce068fe85",
                      ),
                    ),

                    const SizedBox(height: 25),

                    GestureDetector(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const HomeScreen(),
                          ),
                        );
                      },

                      child: const ExploreCard(
                        title: "Car",

                        image:
                        "https://images.unsplash.com/photo-1492144534655-ae79c964c9d7",
                      ),
                    ),

                    const SizedBox(height: 25),

                    GestureDetector(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const HomeScreen(),
                          ),
                        );
                      },

                      child: const ExploreCard(
                        title: "Plant",

                        image:
                        "https://images.unsplash.com/photo-1485955900006-10f4d324d411",
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}