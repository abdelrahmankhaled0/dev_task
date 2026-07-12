import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class RepoBuildShimmer extends StatelessWidget {
  const RepoBuildShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: 10,
          itemBuilder: (context, index) {
            return Container(
              margin: EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: BoxBorder.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ListTile(
                leading: Container(width: 50, height: 12, color: Colors.white),
                title: Container(width: 50, height: 12, color: Colors.white),
                subtitle: Container(width: 50, height: 12, color: Colors.white),
              ),
            );
          },
        ),
      ),
    );
  }
}
