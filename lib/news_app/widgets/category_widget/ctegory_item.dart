import 'package:app_project/news_app/modal/category.dart';
import 'package:app_project/styles.dart';
import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key, required this.x});

  final Category x;

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: CircleAvatar(
        radius: 60,
        backgroundImage: NetworkImage(x.image),
        child: Text(x.name,style: Appstyles.textStyle30,),
      ),
    );
  }
}