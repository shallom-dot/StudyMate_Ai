import 'package:flutter/material.dart';

/// Displays the common Markdown formatting returned by the AI as rich text.
class MarkdownText extends StatelessWidget {
  const MarkdownText({
    super.key,
    required this.data,
    this.style,
    this.textAlign,
  });

  final String data;
  final TextStyle? style;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    final defaultStyle = DefaultTextStyle.of(context).style;
    final baseStyle = style ?? defaultStyle;
    return Text.rich(
      TextSpan(
        style: baseStyle,
        children: _markdownLines(data, baseStyle),
      ),
      textAlign: textAlign,
    );
  }
}

List<InlineSpan> _markdownLines(String markdown, TextStyle baseStyle) {
  final spans = <InlineSpan>[];
  final lines = markdown.trimRight().split('\n');
  var inCodeBlock = false;

  for (var index = 0; index < lines.length; index++) {
    var line = lines[index];
    var lineStyle = baseStyle;
    final trimmed = line.trimLeft();

    if (trimmed.startsWith('```')) {
      inCodeBlock = !inCodeBlock;
      continue;
    }

    if (inCodeBlock) {
      spans.add(
        TextSpan(
          text: '$line\n',
          style: baseStyle.copyWith(
            fontFamily: 'monospace',
            backgroundColor: Colors.black12,
          ),
        ),
      );
      continue;
    }

    if (trimmed == '***' || trimmed == '---' || trimmed == '___') {
      line = '────────────────';
    } else {
      final heading = RegExp(r'^#{1,6}\s+').firstMatch(trimmed);
      if (heading != null) {
        line = trimmed.substring(heading.end);
        lineStyle = baseStyle.copyWith(
          fontWeight: FontWeight.w700,
          fontSize: (baseStyle.fontSize ?? 15.0) + 2.0,
        );
      } else if (RegExp(r'^[-*+]\s+').hasMatch(trimmed)) {
        line = '• ${trimmed.replaceFirst(RegExp(r'^[-*+]\s+'), '')}';
      } else if (RegExp(r'^\d+[.)]\s+').hasMatch(trimmed)) {
        line = trimmed;
      } else if (trimmed.startsWith('> ')) {
        line = '│ ${trimmed.substring(2)}';
        lineStyle = baseStyle.copyWith(fontStyle: FontStyle.italic);
      }
    }

    spans.addAll(_inlineMarkdown(line, lineStyle));
    if (index < lines.length - 1) spans.add(const TextSpan(text: '\n'));
  }

  return spans;
}

List<InlineSpan> _inlineMarkdown(String text, TextStyle baseStyle) {
  final spans = <InlineSpan>[];
  final markerPattern = RegExp(
    r'\*\*\*.+?\*\*\*|\*\*.+?\*\*|__.+?__|~~.+?~~|`[^`]+`|\*[^*\n]+\*|_[^_\n]+_',
  );
  var cursor = 0;

  for (final match in markerPattern.allMatches(text)) {
    if (match.start > cursor) {
      spans.add(TextSpan(text: text.substring(cursor, match.start)));
    }

    final token = match.group(0)!;
    final boldItalic = token.startsWith('***');
    final bold = !boldItalic &&
        (token.startsWith('**') || token.startsWith('__'));
    final strike = token.startsWith('~~');
    final code = token.startsWith('`');
    final delimiterSize = boldItalic ? 3 : bold || strike ? 2 : 1;

    spans.add(
      TextSpan(
        text: token.substring(delimiterSize, token.length - delimiterSize),
        style: baseStyle.copyWith(
          fontWeight: bold || boldItalic ? FontWeight.w700 : null,
          fontStyle: boldItalic || (!bold && !strike && !code)
              ? FontStyle.italic
              : null,
          decoration: strike ? TextDecoration.lineThrough : null,
          fontFamily: code ? 'monospace' : null,
          backgroundColor: code ? Colors.black12 : null,
        ),
      ),
    );
    cursor = match.end;
  }

  if (cursor < text.length) spans.add(TextSpan(text: text.substring(cursor)));
  return spans;
}
