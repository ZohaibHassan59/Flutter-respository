import 'package:flutter/material.dart';

class DetailRowWidget extends StatelessWidget {
  final String label, value;
  const DetailRowWidget({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          Text(value, style: TextStyle(fontSize: 16), textAlign: TextAlign.end,maxLines: 2,),
        ],
      ),
    );
  }
}
