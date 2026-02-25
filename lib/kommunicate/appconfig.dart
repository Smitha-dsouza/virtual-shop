import 'package:kommunicate_flutter/kommunicate_flutter.dart';

class AppConfig {
  static var conversationObject;

  static var APP_ID = '35f847d85aa38c30474f461863de642bd';


  appconfig() async{
    try {
     dynamic conversationObject = {
         'appId': '35f847d85aa38c30474f461863de642bd' // The [APP_ID](https://dashboard.kommunicate.io/settings/install) obtained from kommunicate dashboard.
     };
      dynamic result = await KommunicateFlutterPlugin.buildConversation(conversationObject);
      print("Conversation builder success : " + result.toString());
    } on Exception catch (e) {
      print("Conversation builder error occurred : " + e.toString());
    }
  }
}