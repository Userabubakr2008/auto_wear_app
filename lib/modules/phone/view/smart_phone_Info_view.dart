// ignore: file_names
import 'package:auto_wear_app/theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class SmartPhoneInfoView extends StatelessWidget {
  const SmartPhoneInfoView({super.key, required this.product});

  final Map<String, dynamic> product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.grey900,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios_new, color: AppColors.white70),
        ),
        title: Text(
          product["brand"],
          style: TextStyle(color: AppColors.white70, fontSize: 24),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 180,
              child: PageView.builder(
                itemCount: product["images"].length,
                itemBuilder: (context, index) {
                  return Image.network(
                    product["images"][index],
                    fit: BoxFit.contain,
                  );
                },
              ),
            ),
            const SizedBox(height: 15),
            Text(
              product["title"],
              style: TextStyle(
                color: AppColors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              product["description"],
              style: TextStyle(color: AppColors.white, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
