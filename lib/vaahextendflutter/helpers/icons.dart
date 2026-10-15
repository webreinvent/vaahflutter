import 'package:flutter/widgets.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class VaahIconWidget extends StatelessWidget {
  const VaahIconWidget({super.key, this.icon, this.size, this.color});

  final IconData? icon;
  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return FaIcon(icon == null ? null : FaIconData(icon!), size: size, color: color);
  }
}
