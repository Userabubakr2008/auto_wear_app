import 'package:auto_wear_app/modules/clothes/view/clothes_info_view.dart';
import 'package:auto_wear_app/theme/colors/app_colors.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class ClothesView extends StatefulWidget {
  const ClothesView({super.key});

  @override
  State<ClothesView> createState() => _ClothesViewState();
}

class _ClothesViewState extends State<ClothesView> {
  List<Map<String, dynamic>> productsclot = [];

  @override
  void initState() {
    super.initState();
    fetchProductsClot();
  }

  Future<void> fetchProductsClot() async {
    try {
      var response = await Dio().get("https://fakestoreapi.com/products");
      setState(() {
        // Bu yerda to'g'ridan-to'g'ri ro'yxatni olamiz
        productsclot = List<Map<String, dynamic>>.from(response.data);
      });
    } catch (e) {
      // ignore: avoid_print
      print('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: productsclot.isEmpty
          ? const Center(child: CircularProgressIndicator(color: Colors.white))
          : Padding(
              padding: const EdgeInsets.all(14.0),
              child: GridView.builder(
                itemCount: productsclot.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                ),
                itemBuilder: (context, index) {
                  final product = productsclot[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ClothesInfoView(product: productsclot[index]),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                        color: AppColors.grey800,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.black50,
                            spreadRadius: 1,
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: Image.network(
                              product["image"],
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                          ),
                          Text(
                            product["title"],
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
