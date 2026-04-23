class FoodModel {
  final String name;
  final String categoryId;
  final String imgUrl;
  final double price;
  final bool isFavorite;

  FoodModel({
    required this.name,
    required this.categoryId,
    required this.imgUrl,
    required this.price,
    this.isFavorite = false,
  });

  FoodModel copyWith({
    String? name,
    String? categoryId,
    String? imgUrl,
    double? price,
    bool? isFavorite,
  }) {
    return FoodModel(
      name: name ?? this.name,
      categoryId: categoryId ?? this.categoryId,
      imgUrl: imgUrl ?? this.imgUrl,
      price: price ?? this.price,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

List<FoodModel> food = [
  FoodModel(
    name: 'Beef Burger',
    categoryId: '1',
    imgUrl:
        'https://www.freepnglogos.com/uploads/burger-png/download-hamburger-burger-png-image-png-image-pngimg-15.png',
    price: 8.5,
  ),
  FoodModel(
    name: 'Chicken Burger',
    categoryId: '1',
    imgUrl: 'https://www.pngarts.com/files/3/Chicken-Burger-PNG-Photo.png',
    price: 8.5,
  ),
  FoodModel(
    name: 'Cheese Burger',
    categoryId: '1',
    imgUrl:
        'https://www.pngmart.com/files/16/Cheese-Burger-PNG-Transparent-Image.png',
    price: 8,
  ),
  FoodModel(
    name: 'Chicken Pizza',
    categoryId: '2',
    imgUrl:
        'https://img.pikbest.com/png-images/20250510/pizza-with-chicken-cheese-and-jalape-c3-b1os-a-slice-being-removed_11707679.png!bw700',
    price: 9,
  ),
  FoodModel(
    name: 'Pasta',
    categoryId: '3',
    imgUrl:
        'https://www.pngall.com/wp-content/uploads/2018/04/Pasta-PNG-Image.png',
    price: 7,
  ),
];
