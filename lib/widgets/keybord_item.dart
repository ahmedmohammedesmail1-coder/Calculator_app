import 'package:flutter/material.dart';

import 'custom_elevated_button.dart';

// ignore: must_be_immutable
class KeyboardItem extends StatefulWidget {
  TextEditingController controllerBill;
  TextEditingController controllerTip;
  bool isBillSelected;
  VoidCallback onUpdateSplitTotal;
  KeyboardItem({
    super.key,
    required this.controllerBill,
    required this.controllerTip,
    required this.isBillSelected,
    required this.onUpdateSplitTotal,
  });

  @override
  State<KeyboardItem> createState() => _KeyboardItemState();
}

class _KeyboardItemState extends State<KeyboardItem> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 1,
          color: Colors.grey.withOpacity(0.4),
        ),
        SizedBox(
          height: 60,
          child: Row(
            children: [
              CustomEvalatedButton(
                onPressed: () {
                  onKeyPressed(value: '1');
                },
                data: '1',
              ),
              CustomEvalatedButton(
                data: '2',
                onPressed: () {
                  onKeyPressed(value: '2');
                },
              ),
              CustomEvalatedButton(
                data: '3',
                onPressed: () {
                  onKeyPressed(value: '3');
                },
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          height: 1,
          color: Colors.grey.withOpacity(0.4),
        ),
        SizedBox(
          height: 60,
          child: Row(
            children: [
              CustomEvalatedButton(
                data: '4',
                onPressed: () {
                  onKeyPressed(value: '4');
                },
              ),
              CustomEvalatedButton(
                data: '5',
                onPressed: () {
                  onKeyPressed(value: '5');
                },
              ),
              CustomEvalatedButton(
                onPressed: () {
                  onKeyPressed(value: '6');
                },
                data: '6',
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          height: 1,
          color: Colors.grey.withOpacity(0.4),
        ),
        SizedBox(
          height: 60,
          child: Row(
            children: [
              CustomEvalatedButton(
                data: '7',
                onPressed: () {
                  onKeyPressed(value: '7');
                },
              ),
              CustomEvalatedButton(
                onPressed: () {
                  onKeyPressed(value: '8');
                },
                data: '8',
              ),
              CustomEvalatedButton(
                onPressed: () {
                  onKeyPressed(value: '9');
                },
                data: '9',
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          height: 1,
          color: Colors.grey.withOpacity(0.4),
        ),
        SizedBox(
          height: 60,
          child: Row(
            children: [
              CustomEvalatedButton(
                onPressed: () {
                  onKeyPressed(value: '.');
                },
                data: '.',
              ),
              CustomEvalatedButton(
                onPressed: () {
                  onKeyPressed(value: '0');
                },
                data: '0',
              ),
              CustomEvalatedButton(
                onPressed: () {
                  setState(() {
                    final controller = widget.isBillSelected
                        ? widget.controllerBill
                        : widget.controllerTip;
                    if (controller.text.isNotEmpty) {
                      controller.text = controller.text
                          .substring(0, controller.text.length - 1);
                    }
                    widget.onUpdateSplitTotal();
                  });
                },
                data: '⌫',
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          height: 1,
          color: Colors.grey.withOpacity(0.4),
        ),
      ],
    );
  }

  void onKeyPressed({required String value}) {
    if (widget.isBillSelected) {
      widget.controllerBill.text += value;
    } else {
      widget.controllerTip.text += value;
    }
    widget.onUpdateSplitTotal();
  }
}
