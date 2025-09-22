import 'package:flutter/material.dart';
import 'package:rss_news_app/src/core/constants/app_colors.dart';

class CustomListTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget? icon;
  final String? imageUrl;
  final void Function()? onTap;
  const CustomListTile({
    super.key,
    required this.title,
    required this.subtitle,
    this.icon,
    this.imageUrl,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 4,
      child: ListTile(
        tileColor: AppColors.background,
        leading: imageUrl != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image(
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  image: NetworkImage(imageUrl!),
                ),
              )
            : const Icon(
                Icons.image_not_supported_outlined,
                size: 40,
                color: Colors.grey,
              ),
        title: Text(
          title,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          maxLines: 2,
        ),
        subtitle: Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: icon,
        onTap: onTap,
      ),
    );
  }
}
