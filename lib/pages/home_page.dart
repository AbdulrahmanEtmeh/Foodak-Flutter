import 'package:flutter/material.dart';
import 'package:food_delivery/models/category_model.dart';
import 'package:food_delivery/models/food_model.dart';
import 'package:food_delivery/pages/food_details.dart';
import 'package:food_delivery/utilities/app_assets.dart';
import 'package:food_delivery/widgets/home/category_item.dart';
import 'package:food_delivery/widgets/home/food_grid_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? selectedCategoryId;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    final filteredFood = selectedCategoryId == null
        ? food
        : food.where((f) => f.categoryId == selectedCategoryId).toList();

    return Padding(
      padding: isLandscape
          ? EdgeInsets.symmetric(horizontal: size.width * 0.03)
          : EdgeInsets.all(size.height * 0.02),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              AppAssets.classicBurger,
              height: isLandscape ? size.height * 1 : size.height * 0.21,
              fit: BoxFit.contain,
            ),
            SizedBox(height: size.height * 0.03),
            SizedBox(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) => CategoryItem(
                  index: index,
                  isSelected:
                      categories[index].categoryId == selectedCategoryId,
                  onTap: () {
                    setState(() {
                      selectedCategoryId =
                          categories[index].categoryId == selectedCategoryId
                              ? null
                              : categories[index].categoryId;
                    });
                  },
                ),
              ),
            ),
            SizedBox(height: size.height * 0.03),
            GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredFood.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isLandscape ? 3 : 2,
                  mainAxisSpacing:
                      isLandscape ? size.height * 0.05 : size.height * 0.02,
                  crossAxisSpacing:
                      isLandscape ? size.height * 0.05 : size.height * 0.02,
                ),
                itemBuilder: (context, index) {
                  final realIndex = food.indexOf(filteredFood[index]);
                  return InkWell(
                    onTap: () => Navigator.of(context)
                        .pushNamed(FoodDetails.routeName, arguments: realIndex)
                        .then((value) => setState(() {})),
                    child: FoodGridItem(foodIndex: realIndex),
                  );
                }),
          ],
        ),
      ),
    );
  }
}
