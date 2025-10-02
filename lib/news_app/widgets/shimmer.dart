import 'package:flutter/cupertino.dart' ;
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ArticleShimmerItem extends StatelessWidget {
const ArticleShimmerItem({super.key});

@override
Widget build(BuildContext context) {
return Padding(
padding: const EdgeInsets.all(15.0),
child: Shimmer.fromColors(
baseColor: Colors.grey[300]!,
highlightColor: Colors.grey[100]!,
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [

ClipRRect(
borderRadius: const BorderRadius.only(
topRight: Radius.circular(30),
topLeft: Radius.circular(30),
),
child: Container(
width: double.infinity,
height: 200,
color: Colors.white,
),
),
const SizedBox(height: 8),

// Title Placeholder
Container(
width: double.infinity,
height: 20,
color: Colors.white,
),
const SizedBox(height: 8),

Container(
width: double.infinity,
height: 14,
color: Colors.white,
),
const SizedBox(height: 5),
Container(
width: MediaQuery.of(context).size.width * 0.6,
height: 14,
color: Colors.white,
),
],
),),
);
}}

main(){
  Future.delayed(Duration(seconds: 5),(){

  });
}