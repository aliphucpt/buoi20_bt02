import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class BannerSlider extends StatefulWidget {
  const BannerSlider({super.key});

  @override
  State<BannerSlider> createState() => _BannerSliderState();
}

class _BannerSliderState extends State<BannerSlider> {

  int currentIndex = 0;

  List<String> images = [

    "https://images.unsplash.com/photo-1505693416388-ac5ce068fe85",

    "https://images.unsplash.com/photo-1492144534655-ae79c964c9d7",

    "https://images.unsplash.com/photo-1485955900006-10f4d324d411",

    "https://images.unsplash.com/photo-1519710164239-da123dc03ef4",
  ];

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [

        CarouselSlider(
          items: images.map((image){

            return ClipRRect(
              borderRadius: BorderRadius.circular(20),

              child: Image.network(
                image,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            );

          }).toList(),

          options: CarouselOptions(
            height: 220,
            autoPlay: true,
            viewportFraction: 1,

            onPageChanged: (index, reason){

              setState(() {
                currentIndex = index;
              });
            },
          ),
        ),

        const SizedBox(height: 15),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,

          children: List.generate(
            images.length,
                (index){

              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),

                width: currentIndex == index ? 12 : 8,
                height: currentIndex == index ? 12 : 8,

                decoration: BoxDecoration(
                  color: currentIndex == index
                      ? Colors.orange
                      : Colors.grey.shade400,

                  shape: BoxShape.circle,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}