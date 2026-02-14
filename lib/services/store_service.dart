import 'package:chat_app/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class StoreService {
  static Future<void> saveUserIntoFirestore(UserModel user) async {
    try{
    FirebaseFirestore.instance.collection('users').doc(user.id).set(user.toMap());
    print('user saved successfully');
    }catch(e){
      print ('an error occured in saving user in firestore');
      print(e);
    }
  }
}