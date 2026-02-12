import 'package:flutter/material.dart';

class ChooseTest extends StatelessWidget {
  var testNumber;
  ChooseTest({super.key, required this.testNumber});

  final ValueNotifier<int> selectedIndex = ValueNotifier(0);

  List<String> Tests = ['Theory Test', 'Eye Test', 'Practical Test'];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: Tests.length,
        itemBuilder: (context, index) {
          return ValueListenableBuilder<int>(
            valueListenable: testNumber,

            builder: (context, value, _) {
              return GestureDetector(
                onTap: () {
                  if (testNumber.value == 0) {
                    if (index == 0) {
                      testNumber.value = index;
                    }
                  } else if (testNumber.value == 1) {
                    if (index == 1) {
                      testNumber.value = index;
                    }
                  } else if (testNumber.value == 2) {
                    if (index == 2) {
                      testNumber.value = index;
                    }
                  }
                },
                child: Container(
                  margin: const EdgeInsets.all(8),
                  padding: const EdgeInsets.all(16),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: value == index ? Colors.blue : Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    Tests[index],
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: value == index
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
