import 'package:flutter/material.dart';
import 'package:virtual_shop/screens/chat/chat_screen.dart';

import '../../../constants.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          style: IconButton.styleFrom(
            backgroundColor: kcontentColor,
            padding: const EdgeInsets.all(15),
          ),
          onPressed: () {},
          icon: const Icon(Icons.shopping_bag),
          color: Colors.orange,
          /*Image.asset(
            "images/shop.png",
            height: 20,
          ),*/
        ),
        IconButton(
          style: IconButton.styleFrom(
            backgroundColor: kcontentColor,
            padding: const EdgeInsets.all(15),
          ),
          onPressed: () {
            Navigator.push(context,MaterialPageRoute(builder: (context)=>ChatScreen()));
          },
          iconSize: 30,
          icon: const Icon(Icons.chat_outlined),
          color: Colors.orange,
        ),
      ],
    );
  }
}
