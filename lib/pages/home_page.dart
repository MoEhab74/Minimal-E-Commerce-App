import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:store_app/components/product_grid_view_builder.dart';
import 'package:store_app/models/product_model.dart';
import 'package:store_app/pages/categories_page.dart';
import 'package:store_app/services/get_all_products_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  static const String id = 'HomePage';

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.shopping_cart, color: Colors.black),
          ),
        ],
        title: const Text('New Trend'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      bottomNavigationBar: Container(
        color: const Color(0xfffef7ff),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
          child: GNav(
            backgroundColor: const Color(0xfffef7ff),
            color: Colors.white,
            activeColor: Colors.teal,
            tabBackgroundColor: Colors.blueGrey.shade900,
            textStyle: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
            gap: 8,
            tabs: [
              GButton(icon: Icons.home, text: 'Home', iconColor: Colors.black),
              GButton(
                icon: Icons.category,
                text: 'Categories',
                iconColor: Colors.black,
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context){
                    return CategoriesPageBuilder();
                  }));
                },
              ),
              GButton(
                icon: Icons.favorite,
                text: 'Favorites',
                iconColor: Colors.black,
              ),
              GButton(
                icon: Icons.person,
                text: 'Profile',
                iconColor: Colors.black,
              ),
            ],
          ),
        ),
      ),
      body: FutureBuilder(
        future: GetAllProductsService().getAllProducts(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                style: TextStyle(color: Colors.red, fontSize: 16),
              ),
            );
          }
          // If the data is successfully fetched
          else if (snapshot.hasData) {
            List<ProductModel> products = snapshot.data!;
            return ProductsGridViewBuilder(products: products);
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}


