import 'package:dozen_diamond/articles/models/article_model.dart';
import 'package:dozen_diamond/articles/models/article_response_model.dart';
import 'package:dozen_diamond/articles/services/article_api_service.dart';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ArticleProvider extends ChangeNotifier {
  List<ArticleModel> _articleList = [];

  List<ArticleModel> get articleList => _articleList;

  set articleList(List<ArticleModel> value) {
    _articleList = value;
    notifyListeners();
  }

  bool isGettingArticles = false;
  Future<bool> getArticles() async {
    isGettingArticles = true;
    notifyListeners();
    try {
      ArticleDataResponse res = await ArticleRestApiService().getArticles();
      print("getarticles");
      print(res);
      if (res.status == true) {
      _articleList.clear();
      _articleList = res.data ?? [];
      return true;
      } else {
        return false;
      }
    } catch (err) {
      print(err);
      Fluttertoast.showToast(msg: err.toString());
      return false;
    } finally {
      isGettingArticles = false;
      notifyListeners();
    }
  }
}
