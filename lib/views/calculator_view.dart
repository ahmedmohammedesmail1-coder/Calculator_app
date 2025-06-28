import 'package:calculator__app/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

import '../helper/text_grey.dart';
import '../widgets/keybord_item.dart';

// ignore: must_be_immutable
class CalculatorView extends StatefulWidget {
  const CalculatorView({super.key});

  @override
  State<CalculatorView> createState() => _CalculatorViewState();
}

class _CalculatorViewState extends State<CalculatorView> {
  TextEditingController controllerBill = TextEditingController();

  TextEditingController controllerTip = TextEditingController();
  int splitCount = 1;
  num splitTotal = 0;
  bool isBillSelected = true;
  void resultSplitTotal() {
    double billAmount = double.tryParse(controllerBill.text) ?? 0.0;
    double tipPercentage = double.tryParse(controllerTip.text) ?? 0.0;
    final totalAmount = billAmount + (billAmount * tipPercentage / 100);

    splitTotal = totalAmount / splitCount;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Spacer(),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 50, 10, 0),
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.settings_sharp,
                    size: 35,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 25,
          ),
          Padding(
              padding: const EdgeInsets.only(left: 25),
              child: TextGrey(data: 'Bill Total')),
          Padding(
            padding: const EdgeInsets.only(left: 25),
            child: CustomTextField(
              onTap: () {
                setState(() {
                  isBillSelected = true;
                });
              },
              controller: controllerBill,
            ),
          ),
          Padding(
              padding: const EdgeInsets.only(left: 25),
              child: TextGrey(data: 'Tip')),
          Padding(
            padding: const EdgeInsets.only(left: 25),
            child: Padding(
              padding: const EdgeInsets.only(right: 25),
              child: CustomTextField(
                onTap: () {
                  setState(() {
                    isBillSelected = false;
                  });
                },
                controller: controllerTip,
                suffixText: '%',
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.09),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 16, 10, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(10, 5, 0, 5),
                      child: Row(
                        children: [
                          Text(
                            'Split',
                            style: TextStyle(
                              color: Colors.deepPurple[500],
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          const Spacer(),
                          Padding(
                            padding: const EdgeInsets.only(
                              right: 15,
                            ),
                            child: Text(
                              'Split Total',
                              style: TextStyle(
                                color: Colors.deepPurple[500],
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        IconButton(
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.blue.withOpacity(0.09),
                          ),
                          onPressed: () {
                            if (splitCount > 1) {
                              setState(() {
                                splitCount--;
                              });
                            }
                            resultSplitTotal();
                          },
                          icon: Icon(
                            Icons.remove,
                            color: Colors.deepPurple[300],
                            size: 24,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            splitCount.toString(),
                            style: const TextStyle(
                                color: Colors.teal,
                                fontWeight: FontWeight.w900,
                                fontSize: 30,
                                fontStyle: FontStyle.italic),
                          ),
                        ),
                        IconButton(
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.blue.withOpacity(0.09),
                          ),
                          onPressed: () {
                            setState(() {
                              splitCount++;
                            });
                            resultSplitTotal();
                          },
                          icon: Icon(
                            Icons.add,
                            color: Colors.deepPurple[300],
                            size: 24,
                          ),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(right: 20),
                          child: Text(
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            splitTotal.toStringAsFixed(2),
                            style: const TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.w900,
                                fontSize: 30,
                                fontStyle: FontStyle.italic),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
          Expanded(
            child: KeyboardItem(
              controllerBill: controllerBill,
              controllerTip: controllerTip,
              isBillSelected: isBillSelected,
              onUpdateSplitTotal: () => resultSplitTotal(),
            ),
          ),
          const SizedBox(
            height: 5,
          ),
        ],
      ),
    );
  }
}
