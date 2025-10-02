import 'package:app_project/news_app/widgets/article_widget/article_listview.dart';
import 'package:app_project/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/category_widget/category_listview.dart';
import 'package:app_project/news_app/manager/app_cubit.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context)=>AppCubit()..getArticle(category: "general") ,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.teal,
          title: Text("News App",style: Appstyles.textStyle30,),
        ),
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: categoryListView()),
            SliverToBoxAdapter(child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0,vertical: 15),
              child: Text("General News",style:Appstyles.textStyle30.copyWith(
                  color: Colors.black
              ) ,),
            ),),
            ArticleListview(),
            ],
          ),
        ),
    ) ;

  }
}
