import 'package:auto_wear_app/modules/phone/view/smart_phone_Info_view.dart';
import 'package:auto_wear_app/theme/colors/app_colors.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class PhoneView extends StatefulWidget {
  const PhoneView({super.key});

  @override
  State<PhoneView> createState() => _PhoneViewState();
}

class _PhoneViewState extends State<PhoneView> {
  List<Map<String, dynamic>> products = [];
  @override
  void initState() {
    super.initState();
    fetchproducts();
  }

  Future<void> fetchproducts() async {
    try {
      var resonse = await Dio().get(
        "https://dummyjson.com/products/category/smartphones",
      );
      setState(() {
        products = List<Map<String, dynamic>>.from(resonse.data['products']);
      });
    } catch (e) {
      // ignore: avoid_print
      print('Xatolik yuz berdi: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: products.isEmpty
          ? const Center(child: CircularProgressIndicator(color: Colors.white))
          : Padding(
              padding: const EdgeInsets.all(14.0),
              child: GridView.builder(
                itemCount: products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              SmartPhoneInfoView(product: products[index]),
                        ),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.all(4.0),
                      decoration: BoxDecoration(
                        color: AppColors.grey800,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.black50,
                            spreadRadius: 1,
                            blurRadius: 5,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: Image.network(
                              products[index]["images"][1],
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                          ),
                          Text(
                            products[index]["brand"],
                            style: TextStyle(color: AppColors.white),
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
