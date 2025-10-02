import 'package:flutter_bloc/flutter_bloc.dart';
import '../modal/article.dart';
import '../network/API.dart';
import 'app_state.dart';

class AppCubit extends Cubit<AppState>{
  ApiService apiService = ApiService();
  List<Article> NewArticle = [];
  AppCubit():super(InitialState());
getArticle({required String category})async{
  emit(LoadingState());
  try {
    NewArticle = await apiService.getNews(category: "sports");
    emit(SuccessState (articles: NewArticle,));
  } on Exception catch (e) {
   emit(ErorrState(message: e.toString()));
  }
}
}