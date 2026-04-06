
import 'package:flutter/cupertino.dart';

class ResumeBlockWidget extends StatelessWidget {
  const ResumeBlockWidget({
    super.key,
    this.title,
    this.subtitle,
    this.trailing,
    this.description,
  });

  final String? title;
  final String? subtitle;
  final String? trailing;
  final String? description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title ?? '',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              if ((trailing ?? '').isNotEmpty) Text(trailing!),
            ],
          ),
          if ((subtitle ?? '').isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(subtitle!),
            ),
          if ((description ?? '').isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(description!),
            ),
        ],
      ),
    );
  }
}
