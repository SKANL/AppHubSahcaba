import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';
import 'package:sahcaba/core/constants/app_constants.dart';
import 'package:sahcaba/core/theme/theme_extensions.dart';

class BigCardWidget extends StatelessWidget {
  final WordPair pair;

  const BigCardWidget({super.key, required this.pair});

  @override
  Widget build(BuildContext context) {
    final style = context.textStyles.displayMedium!.copyWith(
      color: context.colors.onPrimary,
    );

    return Card(
      color: context.colors.primary,
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Text(
          pair.asLowerCase,
          style: style,
          semanticsLabel: "${pair.first} ${pair.second}",
        ),
      ),
    );
  }
}
