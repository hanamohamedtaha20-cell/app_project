import '../modal/article.dart';

abstract class AppState  {}
class InitialState extends AppState{}
class LoadingState extends AppState{}
class SuccessState extends AppState{
  final List<Article> articles;

  SuccessState({required this.articles});
}
class ErorrState extends AppState{
  final String message;

  ErorrState({required this.message});
}