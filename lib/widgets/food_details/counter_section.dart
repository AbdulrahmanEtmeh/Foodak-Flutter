import 'package:flutter/material.dart';

class CounterSection extends StatelessWidget {
  final int counter;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const CounterSection({
    super.key,
    required this.counter,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SizedBox(
      width: size.width * 0.3,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            InkWell(
              onTap: onDecrement,
              child: Text('-',
                  style: Theme.of(context).textTheme.displayMedium!.copyWith(
                        color: counter > 1 ? Colors.black : Colors.grey,
                      )),
            ),
            Text(counter.toString(),
                style: Theme.of(context).textTheme.headlineMedium),
            InkWell(
                onTap: onIncrement,
                child:
                    Text('+', style: Theme.of(context).textTheme.displaySmall)),
          ],
        ),
      ),
    );
  }
}
