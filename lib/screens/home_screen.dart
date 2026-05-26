import 'package:flutter/material.dart';

import '../widgets/banner_slider.dart';
import '../widgets/best_seller_card.dart';
import '../widgets/category_icon.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  //////////////////////////////////////////////////////
  /// PRODUCT
  //////////////////////////////////////////////////////

  List<Map<String, dynamic>> products = [

    {
      "title": "Plant",
      "rating": 5,
      "image":
      "https://images.unsplash.com/photo-1485955900006-10f4d324d411",
    },

    {
      "title": "Lamp",
      "rating": 4,
      "image":
      "https://images.unsplash.com/photo-1505693416388-ac5ce068fe85",
    },

    {
      "title": "Chair",
      "rating": 3,
      "image":
      "https://images.unsplash.com/photo-1519710164239-da123dc03ef4",
    },
  ];

  //////////////////////////////////////////////////////
  /// CATEGORY
  //////////////////////////////////////////////////////

  List<Map<String, dynamic>> categories = [

    {
      "title": "Music",
      "icon": Icons.music_note,
    },

    {
      "title": "Property",
      "icon": Icons.home_work_outlined,
    },

    {
      "title": "Game",
      "icon": Icons.sports_esports,
    },

    {
      "title": "Gadget",
      "icon": Icons.phone_android,
    },

    {
      "title": "Electronic",
      "icon": Icons.tv,
    },

    {
      "title": "Office",
      "icon": Icons.apartment,
    },

    {
      "title": "Transport",
      "icon": Icons.local_shipping,
    },

    {
      "title": "Book",
      "icon": Icons.menu_book,
    },
  ];

  //////////////////////////////////////////////////////
  /// FILTER
  //////////////////////////////////////////////////////

  List<Map<String, dynamic>> filteredProducts = [];
  List<Map<String, dynamic>> filteredCategories = [];

  @override
  void initState() {
    super.initState();

    filteredProducts = products;
    filteredCategories = categories;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.white,

      body: SafeArea(

        child: SingleChildScrollView(

          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                //////////////////////////////////////////////////////
                /// TOP
                //////////////////////////////////////////////////////

                Row(
                  children: [

                    GestureDetector(

                      onTap: (){
                        Navigator.pop(context);
                      },

                      child: Container(

                        padding: const EdgeInsets.all(10),

                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(12),
                        ),

                        child: const Icon(Icons.arrow_back),
                      ),
                    ),

                    const Spacer(),

                    Stack(
                      children: [

                        const Icon(
                          Icons.shopping_cart_outlined,
                          size: 34,
                        ),

                        Positioned(
                          right: 0,
                          child: Container(
                            width: 12,
                            height: 12,

                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                //////////////////////////////////////////////////////
                /// HEADER
                //////////////////////////////////////////////////////

                const Text(
                  "Welcome back,",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 5),

                const Text(
                  "Samantha William",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 25),

                //////////////////////////////////////////////////////
                /// SEARCH
                //////////////////////////////////////////////////////

                Row(
                  children: [

                    Expanded(
                      child: Container(
                        height: 55,

                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(15),
                        ),

                        child: TextField(

                          onChanged: (value){

                            setState(() {

                              ////////////////////////////////////////////////////
                              /// FILTER PRODUCT
                              ////////////////////////////////////////////////////

                              filteredProducts =
                                  products.where((item){

                                    return item["title"]
                                        .toString()
                                        .toLowerCase()
                                        .contains(
                                      value.toLowerCase(),
                                    );

                                  }).toList();

                              ////////////////////////////////////////////////////
                              /// FILTER CATEGORY
                              ////////////////////////////////////////////////////

                              filteredCategories =
                                  categories.where((item){

                                    return item["title"]
                                        .toString()
                                        .toLowerCase()
                                        .contains(
                                      value.toLowerCase(),
                                    );

                                  }).toList();
                            });
                          },

                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: "Searching item",
                            prefixIcon: Icon(Icons.search),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    //////////////////////////////////////////////////////
                    /// FILTER BUTTON
                    //////////////////////////////////////////////////////

                    GestureDetector(

                      onTap: (){

                        setState(() {

                          filteredProducts = products;
                          filteredCategories = categories;
                        });
                      },

                      child: Container(
                        width: 55,
                        height: 55,

                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(15),
                        ),

                        child: const Icon(
                          Icons.tune,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                //////////////////////////////////////////////////////
                /// SLIDER
                //////////////////////////////////////////////////////

                const BannerSlider(),

                const SizedBox(height: 30),

                //////////////////////////////////////////////////////
                /// CATEGORY
                //////////////////////////////////////////////////////

                GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 20,
                  childAspectRatio: 0.8,

                  children: filteredCategories.map((item){

                    return CategoryIcon(
                      icon: item["icon"],
                      title: item["title"],
                    );

                  }).toList(),
                ),

                const SizedBox(height: 30),

                //////////////////////////////////////////////////////
                /// BEST SELLER
                //////////////////////////////////////////////////////

                Row(
                  children: [

                    const Text(
                      "Best Seller",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Spacer(),

                    Text(
                      "See All",
                      style: TextStyle(
                        color: Colors.orange.shade700,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                //////////////////////////////////////////////////////
                /// PRODUCT LIST
                //////////////////////////////////////////////////////

                SizedBox(
                  height: 220,

                  child: ListView(

                    scrollDirection: Axis.horizontal,

                    children: filteredProducts.map((item){

                      return Padding(
                        padding: const EdgeInsets.only(right: 15),

                        child: BestSellerCard(
                          title: item["title"],
                          rating: item["rating"],
                          image: item["image"],
                        ),
                      );

                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}