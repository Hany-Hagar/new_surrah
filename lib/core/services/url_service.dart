import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:in_app_review/in_app_review.dart';

class UrlService {
  UrlService._();

  static const _packageId = 'com.surrah.app';
  static const _url =
      'https://play.google.com/store/apps/details?id=$_packageId';

  static final _review = InAppReview.instance;

  static Future<bool> openLink(String url) {
    return launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  static Future<bool> openApp() => openLink(_url);

  static Future<void> shareApp({String? message}) async {
    final text = message == null ? _url : '$message\n$_url';
    await SharePlus.instance.share(ShareParams(text: text));
  }

  static Future<void> rateApp() async {
    if (await _review.isAvailable()) {
      await _review.requestReview();
    } else {
      await openApp();
    }
  }
}
