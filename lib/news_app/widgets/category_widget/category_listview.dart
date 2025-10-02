import 'package:app_project/news_app/modal/category.dart';
import 'package:app_project/news_app/widgets/category_widget/ctegory_item.dart';
import 'package:flutter/material.dart';

class categoryListView extends StatelessWidget {
  const categoryListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context,index){
          return CategoryItem(x: newscategory[index]);
        },itemCount: newscategory.length,
      ),
    );
  }
}
