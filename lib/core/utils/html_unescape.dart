import 'package:html_unescape/html_unescape.dart';

String cleanHtml(String htmlString) {
  var unescape = HtmlUnescape();
  // Remove all HTML tags
  String text = htmlString.replaceAll(RegExp(r'<[^>]*>'), '\n');
  // Decode HTML entities (like &amp;)
  text = unescape.convert(text);
  // Clean up multiple newlines/spaces
  text = text.replaceAll(RegExp(r'\n+'), '\n').trim();
  return text;
}