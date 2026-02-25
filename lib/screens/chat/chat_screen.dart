import 'package:flutter/material.dart';
import 'package:kommunicate_flutter/kommunicate_flutter.dart';
import 'package:virtual_shop/kommunicate/appconfig.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  TextStyle style = const TextStyle(fontFamily: 'Montserrat', fontSize: 20.0);
  bool isGroupInProgress = false;
  bool isLoading = false; // To track if the conversation is being built.

  // Open existing conversation
  Future<void> openConversation() async {
    try {
      await KommunicateFlutterPlugin.openConversations();
    } catch (e) {
      print("Error opening conversation: $e");
    }
  }

  // Build a new conversation
  Future<void> buildConversation() async {
    setState(() {
      isLoading = true; // Show loading indicator when building conversation
    });

    dynamic conversationObject = {
      'appId': AppConfig.APP_ID,
      'isSingleConversation': false,
    };

    try {
      final result = await KommunicateFlutterPlugin.buildConversation(conversationObject);
      print("Conversation builder success: $result");
    } catch (error) {
      print("Conversation builder error occurred: $error");
      // Handle error appropriately, maybe show a message to the user
    } finally {
      setState(() {
        isLoading = false; // Hide loading indicator
      });
    }
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xff5c5aa7),
        title: const Text('Shopping-Assistance'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center, // Centers content vertically
        crossAxisAlignment: CrossAxisAlignment.center, // Centers content horizontally
        children: [
          Material(
            elevation: 5.0,
            borderRadius: BorderRadius.circular(30.0),
            color: const Color(0xff5c5aa7),
            child: MaterialButton(
              onPressed: openConversation,
              minWidth: 400,
              padding: const EdgeInsets.fromLTRB(20.0, 15.0, 20.5, 14.0),
              child: Text(
                'Open Conversation',
                textAlign: TextAlign.center,
                style: style.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Material(
            elevation: 5.0,
            borderRadius: BorderRadius.circular(30.0),
            color: const Color(0xff5c5aa7),
            child: MaterialButton(
              onPressed: buildConversation,
              minWidth: 400,
              padding: const EdgeInsets.fromLTRB(20.0, 15.0, 20.5, 14.0),
              child: Text(
                'Build Conversation',
                textAlign: TextAlign.center,
                style: style.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          if (isLoading) const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}
