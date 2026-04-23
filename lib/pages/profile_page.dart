import 'package:flutter/material.dart';
import 'package:food_delivery/utilities/app_assets.dart';
import 'package:food_delivery/widgets/profile_list_tile.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Widget avatar(BuildContext context,
      {required double height, required double width}) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(200),
        color: Theme.of(context).colorScheme.onPrimary,
        image: const DecorationImage(
          image: AssetImage(
            AppAssets.avatar,
          ),
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  Widget ordersAndVouchers(
    BuildContext context, {
    required String title,
    required int number,
    required double numFontSize,
    required double nameFontSize,
  }) {
    return Column(
      children: [
        Text(
          number.toString(),
          style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                color: Theme.of(context).colorScheme.onPrimary,
                fontWeight: FontWeight.w800,
                fontSize: numFontSize,
              ),
        ),
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: nameFontSize,
              ),
        )
      ],
    );
  }

  Widget landscapeProfileHeader(
      BuildContext context, Size size, Text username) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Column(children: [
          avatar(context, height: size.height * 0.5, width: size.height * 0.5),
          username
        ]),
        Column(
          children: [
            ordersAndVouchers(
              context,
              number: 50,
              title: 'Orders',
              numFontSize: size.width * 0.025,
              nameFontSize: size.width * 0.025,
            ),
            ordersAndVouchers(
              context,
              number: 10,
              title: 'Vouchers',
              numFontSize: size.width * 0.025,
              nameFontSize: size.width * 0.025,
            ),
          ],
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    final Text username = Text(
      'Abdulrahman Etmeh',
      style: Theme.of(context)
          .textTheme
          .headlineMedium!
          .copyWith(fontWeight: FontWeight.w500),
    );
    return Padding(
      padding: EdgeInsets.symmetric(
          vertical: size.height * 0.02,
          horizontal: isLandscape ? size.width * 0.04 : size.width * 0.01),
      child: SingleChildScrollView(
        child: Column(
          children: [
            if (isLandscape) ...[
              landscapeProfileHeader(context, size, username),
              SizedBox(height: size.height * 0.1),
            ],
            if (!isLandscape) ...[
              avatar(
                context,
                height: size.height * 0.18,
                width: size.width * 0.4,
              ),
              username,
              SizedBox(height: size.height * 0.02),
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                ordersAndVouchers(
                  context,
                  number: 50,
                  title: 'Orders',
                  numFontSize: size.height * 0.025,
                  nameFontSize: size.height * 0.028,
                ),
                ordersAndVouchers(
                  context,
                  number: 10,
                  title: 'Vouchers',
                  numFontSize: size.height * 0.025,
                  nameFontSize: size.height * 0.028,
                ),
              ]),
              SizedBox(height: size.height * 0.04)
            ],
            const Divider(),
            const ProfileListTile(
                iconData: Icons.shopping_bag, title: 'Past orders'),
            const Divider(),
            const ProfileListTile(
                iconData: Icons.shopping_cart_rounded,
                title: 'Available Vouchers'),
            const Divider(),
          ],
        ),
      ),
    );
  }
}
