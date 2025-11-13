import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/news_model.dart';
import '../constants/colors.dart';

class NewsCard extends StatelessWidget {
  final Article article;
  final VoidCallback onTap;

  const NewsCard({
    Key? key,
    required this.article,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.only(bottom: 16),
      child: ListTile(
        contentPadding: EdgeInsets.all(16),
        leading: article.urlToImage != null
            ? Container(
          width: 80,
          height: 80,
          child: CachedNetworkImage(
            imageUrl: article.urlToImage!,
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(
              color: AppColors.borderColor,
              child: Center(child: CircularProgressIndicator()),
            ),
            errorWidget: (context, url, error) => Container(
              color: AppColors.borderColor,
              child: Icon(Icons.article),
            ),
          ),
        )
            : Container(
          width: 80,
          height: 80,
          color: AppColors.borderColor,
          child: Icon(Icons.article),
        ),
        title: Text(
          article.title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.textColor,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 8),
            Text(
              article.source.name,
              style: TextStyle(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 4),
            Text(article.formattedDate),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}