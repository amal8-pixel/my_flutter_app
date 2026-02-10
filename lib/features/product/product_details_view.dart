import 'package:flutter/material.dart';
import 'product_model.dart';


class ProductDetailsView extends StatelessWidget {
    final ProductModel product;

    const ProductDetailsView({super.key, required this.product});

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(
                title: Text(product.name),
                backgroundColor: Colors.orange,
            ),
            body: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                    children: [
                        //عرض الصوره
                        Expanded(
                            child: Image.asset(
                                product.image,
                                fit: BoxFit.contain,
                            ),
                        ),
                        const SizedBox(height: 12),
                        //اسم المنتج
                        Text(
                            product.name,
                            style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                            ),
                        ),
                        const SizedBox(height: 12),
                        //السعر
                        Text(
                            '${product.price.toStringAsFixed(2)} ر.س',
                            style: TextStyle(
                                fontSize: 18,
                                color: Colors.orange[700],
                            ),
                        ),
                        const SizedBox(height: 12),
                        //الوصف
                        Text(
                            product.description,
                            style: const TextStyle(
                                color: Colors.grey,
                            ),
                            textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 18),
                        SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                                onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content:Text('تمت اضافه المنتج الي السله')),
                                    );
                                },
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.orange,
                                    padding: const EdgeInsets.symmetric(vertical: 14),
                                ),
                                child: const Text(
                                    'اضف الي السله',
                                    style: TextStyle(fontSize: 18),
                                ),
                            ),
                        ),
                        

                    ],
                ),
            ),
        );
    }

}