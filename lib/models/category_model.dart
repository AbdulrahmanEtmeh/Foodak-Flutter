import 'package:food_delivery/utilities/app_assets.dart';

class CategoryModel {
  final String categoryId;
  final String categoryTitle;
  final String imgPath;

  CategoryModel(
      {required this.categoryId,
      required this.categoryTitle,
      required this.imgPath});
}

List<CategoryModel> categories = [
  CategoryModel(
      categoryId: '1', categoryTitle: 'Burger', imgPath: AppAssets.burgerIcon),
  CategoryModel(
      categoryId: '2', categoryTitle: 'Pizza', imgPath: AppAssets.pizzaIcon),
  CategoryModel(
      categoryId: '3',
      categoryTitle: 'Spaguetti',
      imgPath: AppAssets.spaguettiIcon),
  CategoryModel(
      categoryId: '4', categoryTitle: 'Salad', imgPath: AppAssets.saladIcon),
];
