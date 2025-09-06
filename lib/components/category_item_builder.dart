import 'package:flutter/material.dart';
import 'package:store_app/components/category_item.dart';
import 'package:store_app/services/get_all_categories_service.dart';

class CategoryItemBuilder extends StatelessWidget {
  const CategoryItemBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: GetAllCategoriesService().getAllCategories(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          List<dynamic> categories = snapshot.data!;
          return Scaffold(
            appBar: AppBar(
              title: const Text('New Trend'),
              centerTitle: true,
              backgroundColor: Colors.teal,
            ),
            body: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CategoryItem(category: categories[index]),
                    );
                  },
                ),
              ],
            ),
          );
        } else {
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }
      },
    );
  }
}