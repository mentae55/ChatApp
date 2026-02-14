import 'package:chat_app/models/user_model.dart';
import 'package:flutter/cupertino.dart';

ViewModel vm = ViewModel();

class ViewModel {
  ValueNotifier<List<UserModel>> users = ValueNotifier([]);

}
