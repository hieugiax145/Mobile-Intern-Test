import 'package:diacritic/diacritic.dart';
import 'package:flutter/material.dart';
import 'package:intern_test/core/utils/extensions.dart';

class LocationTile extends StatelessWidget {
  const LocationTile({super.key, this.title, this.query, this.onTap});

  final String? title;
  final String? query;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: Row(
        children: [
          Icon(Icons.location_on_outlined, size: 24),
          Expanded(flex: 1, child: highlightText(title ?? "", query ?? "")),
          IconButton(
            onPressed: onTap,
            // padding: EdgeInsets.all(0),
            // constraints: BoxConstraints(),
            icon: Icon(Icons.directions, size: 24),
          ),
        ].addBetween(SizedBox(width: 8)),
      ),
    );
  }

  //highlight key search
  Widget highlightText(String text, String query) {
    if (query.trim().isEmpty) return Text(text);

    final plainText = removeDiacritics(text.toLowerCase().trim());
    final plainQuery = removeDiacritics(query.toLowerCase().trim());
    final index = plainText.indexOf(plainQuery);

    if (index < 0) {
      return RichText(
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        text: TextSpan(
          text: text,
          style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
        ),
      );
    }

    return RichText(
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
        children: [
          TextSpan(text: text.substring(0, index)),
          TextSpan(
            text: text.substring(index, index + query.length),
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w700),
          ),
          TextSpan(text: text.substring(index + query.length)),
        ],
      ),
    );
  }
}
