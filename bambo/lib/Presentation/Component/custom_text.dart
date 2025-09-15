import 'package:flutter/material.dart';

class EmojiText extends StatelessWidget {
  final String text;
  final String textFontFamily; // فونت متن
  final String emojiFontFamily; // فونت ایموجی
  final double fontSize;

  EmojiText({
    required this.text,
    required this.textFontFamily,
    required this.emojiFontFamily,
    this.fontSize = 16,
  });

  @override
  Widget build(BuildContext context) {
    // الگوی تشخیص ایموجی
    final RegExp emojiRegex = RegExp(
        r'(\p{Emoji_Presentation}|\p{Emoji}\uFE0F|\p{Emoji_Modifier_Base}|\u200D|\p{Emoji_Modifier})',
        unicode: true);

    // تقسیم متن به بخش‌های ایموجی و غیرایموجی
    final matches = emojiRegex.allMatches(text);
    List<InlineSpan> spans = [];
    int lastMatchEnd = 0;

    for (final match in matches) {
      if (match.start > lastMatchEnd) {
        spans.add(TextSpan(
          text: text.substring(lastMatchEnd, match.start),
          style: TextStyle(
            fontFamily: textFontFamily,
            fontSize: fontSize,
          ),
        ));
      }
      spans.add(TextSpan(
        text: match.group(0),
        style: TextStyle(
          fontFamily: emojiFontFamily,
          fontSize: fontSize + 4,
        ),
      ));
      lastMatchEnd = match.end;
    }

    // افزودن متن باقی‌مانده
    if (lastMatchEnd < text.length) {
      spans.add(TextSpan(
        text: text.substring(lastMatchEnd),
        style: TextStyle(
          fontFamily: textFontFamily,
          fontSize: fontSize,
        ),
      ));
    }

    return RichText(
      text: TextSpan(children: spans, style: TextStyle(color: Colors.black)),
    );
  }
}
