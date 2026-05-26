import 'package:flutter/material.dart';

class BestSellerCard extends StatelessWidget {

  final String title;
  final String image;
  final int rating;

  const BestSellerCard({
    super.key,
    required this.title,
    required this.image,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      width: 170,

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 8,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          //////////////////////////////////////////////////////
          /// IMAGE
          //////////////////////////////////////////////////////

          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(20),
            ),

            child: Image.network(
              image,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          //////////////////////////////////////////////////////
          /// CONTENT
          //////////////////////////////////////////////////////

          Padding(
            padding: const EdgeInsets.all(12),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                //////////////////////////////////////////////////////
                /// STAR
                //////////////////////////////////////////////////////

                Row(
                  children: [

                    Row(

                      children: List.generate(5, (index){

                        return Icon(

                          Icons.star,

                          color: index < rating
                              ? Colors.orange
                              : Colors.grey.shade300,

                          size: 18,
                        );
                      }),
                    ),

                    const SizedBox(width: 5),

                    Text(
                      "$rating.0",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}