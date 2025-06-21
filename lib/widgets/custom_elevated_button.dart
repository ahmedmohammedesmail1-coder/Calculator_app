import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomEvalatedButton extends StatelessWidget {
  CustomEvalatedButton(
      {super.key, required this.data, required this.onPressed});
  String data;
  void Function() onPressed;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: const ContinuousRectangleBorder(),
                elevation: 0,
                backgroundColor: Colors.white,
              ),
              onPressed: onPressed,
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                child: FittedBox(
                  fit: BoxFit.none,
                  child: Text(
                    data,
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.normal,
                      fontSize: 30,
                      fontStyle: FontStyle.normal,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Container(
            width: 2,
            height: 60,
            color: Colors.grey.withOpacity(0.4),
          ),
        ],
      ),
    );
  }
}
