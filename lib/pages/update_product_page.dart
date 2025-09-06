import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:store_app/components/simple_elevated_buttom.dart';
import 'package:store_app/components/simple_snack_bar.dart';
import 'package:store_app/components/simple_text_field.dart';
import 'package:store_app/models/product_model.dart';
import 'package:store_app/services/update_product_service.dart';

class UpdateProductPage extends StatefulWidget {
  UpdateProductPage({super.key});
  static String id = 'UpdateProductPage';

  @override
  State<UpdateProductPage> createState() => _UpdateProductPageState();
}

class _UpdateProductPageState extends State<UpdateProductPage> {
  String? productName;

  String? description;

  double? price;

  String? image;

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    ProductModel product =
        ModalRoute.of(context)!.settings.arguments as ProductModel;
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Update Product', style: TextStyle(color: Colors.black)),
          centerTitle: true,
          backgroundColor: Colors.teal,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 100),
                SimpleTextFormField(
                  hintText: 'Product Name',
                  onChanged: (data) {
                    productName = data;
                  },
                ),
                SizedBox(height: 16),
                SimpleTextFormField(
                  hintText: 'Description',
                  onChanged: (data) {
                    description = data;
                  },
                ),
                SizedBox(height: 16),
                SimpleTextFormField(
                  hintText: 'Price',
                  onChanged: (data) {
                    // try to Convert the enterd data to double, if faild ===> it will be null 
                    price = double.tryParse(data);
                  },
                  inputType: TextInputType.number,
                ),
                SizedBox(height: 16),
                SimpleTextFormField(
                  hintText: 'Image',
                  onChanged: (data) {
                    image = data;
                  },
                ),
                SizedBox(height: 50),
                SimpleElevatedButton(
                  text: 'Update',
                  onPressed: () async {
                    isLoading = true;
                    setState(() {});
                    try {
                      await updateProduct(product);
                      showSnackBar(context, 'Product updated successfully');
                    } catch (e) {
                      showSnackBar(context, 'Error: ${e.toString()}');
                    }
                    isLoading = false;
                    setState(() {});
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> updateProduct(ProductModel product) async {
    await UpdateProductService().updateProduct(
      id: product.id,
      title: productName ?? product.title,
      price: price ?? product.price,
      category: product.category,
      description: description ?? product.description,
      image: image ?? product.image,
    );
  }
}
