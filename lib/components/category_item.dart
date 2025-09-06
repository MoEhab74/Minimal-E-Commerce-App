import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.category,
  });

  final dynamic category;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blueGrey,
        borderRadius: BorderRadius.all(Radius.circular(32)),
      ),
      width: 200,
      height: 70,
      child: Center(
        child: Text(
          category,
          style: TextStyle(color: Colors.black,fontSize: 20),
        ),
      ),
    );
  }
}