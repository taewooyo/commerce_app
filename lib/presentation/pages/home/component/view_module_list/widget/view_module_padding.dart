import 'package:flutter/material.dart';

import '../../../../../../core/utils/constant.dart';

class ViewModulePadding extends StatelessWidget {
  final Widget child;

  const ViewModulePadding({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: Constants.horizontalPadding, child: child);
  }
}
