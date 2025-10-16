import 'package:auto_wear_app/modules/clothes/view/clothes_view.dart';
import 'package:auto_wear_app/modules/phone/view/phone_view.dart';
import 'package:auto_wear_app/theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.grey900,
          title: Text("Auto Wear", style: TextStyle(color: AppColors.white)),
          centerTitle: true,
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(50),
            child: Theme(
              data: Theme.of(context).copyWith(
                splashFactory: NoSplash.splashFactory,
                highlightColor: AppColors.transparent,
              ),
              child: TabBar(
                indicatorColor: Colors.transparent, // tab ostidagi chiziq rangi
                labelColor: AppColors.white,
                unselectedLabelColor: AppColors.white38,
                dividerHeight: 0,
                tabs: const [
                  Tab(text: "Phones"),
                  Tab(text: "Clothes"),
                ],
              ),
            ),
          ),
        ),
        body: const TabBarView(children: [PhoneView(), ClothesView()]),
      ),
    );
  }
}
