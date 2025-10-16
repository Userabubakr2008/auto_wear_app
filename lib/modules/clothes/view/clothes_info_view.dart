import 'package:auto_wear_app/theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class ClothesInfoView extends StatelessWidget {
  const ClothesInfoView({super.key, required this.product});

  final Map<String, dynamic> product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.grey900,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: AppColors.white70),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          product["title"],
          style: TextStyle(color: AppColors.white70),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                product["image"],
                height: 185,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              product["description"],
              style: TextStyle(color: AppColors.white, fontSize: 16),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
