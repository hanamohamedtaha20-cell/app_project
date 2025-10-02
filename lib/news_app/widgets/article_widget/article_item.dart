import 'package:flutter/material.dart';
import '../../modal/article.dart';
import '../expandable_text.dart';
class ArticleItem extends StatelessWidget {
  const ArticleItem({super.key,required this.article});
  final Article article;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            ClipRRect(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(30),
                  topLeft: Radius.circular(30),
                ),
                child: Image.network(
                  fit: BoxFit.fill,
                  article.urlToImage??"https://cdn.pixabay.com/photo/2016/11/20/08/27/rappelling-1842180_640.jpg",
                  width: double.infinity,height:200 ,)),
            ExpandableText(
              text:article.title,
            ),
            ExpandableText(text:article.description ??"No Description" ,)
          ],
        ),
      );
  }
}