import 'dart:developer';

import 'package:url_launcher/url_launcher.dart';

Future<void> urlLauncher(String url) async {
  final uri = Uri.parse(url);

  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } else {
    log(url);
    throw Exception("Couldn't launch $url");
  }
}
