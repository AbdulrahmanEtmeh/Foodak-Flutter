import 'package:flutter/material.dart';
import 'package:food_delivery/models/food_model.dart';
import 'package:food_delivery/widgets/food_details/counter_section.dart';
import 'package:food_delivery/widgets/food_details/properties_section.dart';

import '../widgets/favorite_button.dart';
import '../widgets/food_details/custom_back_button.dart';

class FoodDetails extends StatefulWidget {
  const FoodDetails({super.key});

  static const String routeName = '/food-details';

  @override
  State<FoodDetails> createState() => _FoodDetailsState();
}

class _FoodDetailsState extends State<FoodDetails> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final int foodIndex = ModalRoute.of(context)!.settings.arguments as int;
    final double totalPrice = food[foodIndex].price * quantity;

    return Scaffold(
        body: Column(
      children: [
        Expanded(
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                backgroundColor: Colors.grey.withOpacity(0.2),
                leading: Padding(
                  padding: const EdgeInsets.all(8),
                  child: CustomBackButton(size: size.height * 0.025),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: FavoriteButton(
                        foodIndex: foodIndex, size: size.height * 0.03),
                  ),
                ],
                expandedHeight: size.height * 0.4,
                flexibleSpace: FlexibleSpaceBar(
                  background: Padding(
                    padding:
                        const EdgeInsets.only(bottom: 48, left: 16, right: 16),
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Image.network(
                        food[foodIndex].imgUrl,
                        height: size.height * 0.275,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                sliver: SliverList(
                    delegate: SliverChildListDelegate([
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(food[foodIndex].name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineMedium!
                                      .copyWith(fontWeight: FontWeight.w500)),
                              const SizedBox(height: 4),
                              Text('Category',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium!
                                      .copyWith(
                                          color: Colors.grey,
                                          fontWeight: FontWeight.w600)),
                            ],
                          ),
                          CounterSection(
                            counter: quantity,
                            onIncrement: () {
                              setState(() {
                                quantity++;
                              });
                            },
                            onDecrement: () {
                              if (quantity > 1) {
                                setState(() {
                                  quantity--;
                                });
                              }
                            },
                          ),
                        ],
                      ),
                      SizedBox(height: size.longestSide * 0.03),
                      const PropertiesSection(),
                      SizedBox(height: size.longestSide * 0.02),
                      const Text(
                          'Loerm ipsuim Loerm ipsuimLoerm ipsuimLoerm ipsuimLoerm ipsuimLoerm ipsuimLoerm ipsuimLoerm ipsuimLoerm ipsuimLoerm ipsuimLoerm '),
                      SizedBox(height: size.longestSide * 0.02),
                      const SizedBox(height: 500)
                    ],
                  ),
                ])),
              )
            ],
          ),
        ),
        Padding(
          padding:
              const EdgeInsets.only(left: 8, right: 8, bottom: 16, top: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Row(
                    children: [
                      Text(
                        '\$ ${totalPrice.toStringAsFixed(2)}',
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall!
                            .copyWith(
                              color: Theme.of(context).colorScheme.onPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      SizedBox(width: size.width * 0.1),
                      Expanded(
                        child: SizedBox(
                          height: size.height * 0.05,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.onPrimary,
                                borderRadius: BorderRadius.circular(10)),
                            child: TextButton(
                              onPressed: () {},
                              child: Text('Checkout',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall!
                                      .copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600)),
                            ),
                          ),
                        ),
                      )
                    ],
                  )
                ],
              )
            ],
          ),
        ),
      ],
    ));
  }
}
