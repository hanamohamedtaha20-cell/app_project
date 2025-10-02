import 'package:app_project/news_app/widgets/article_widget/article_item.dart';
import 'package:app_project/news_app/widgets/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../manager/app_state.dart';
import 'package:app_project/news_app/manager/app_cubit.dart';

class ArticleListview extends StatelessWidget {
  const ArticleListview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit , AppState > (builder: (context,state) {
      if(state is SuccessState){
        return SliverList.builder(itemBuilder: (context,index){
        return ArticleItem(article: state.articles[index],);
        },itemCount: 5,
        );
      }
      else if (state is ErorrState){
        return SliverToBoxAdapter(child: Text("Error ${state.message}"));

      }
      return SliverList.builder(
          itemBuilder: (context, index) => const ArticleShimmerItem(),);
    });
  }
}
