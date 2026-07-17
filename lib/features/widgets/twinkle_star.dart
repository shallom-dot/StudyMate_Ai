import 'package:flutter/material.dart';

class TwinkleStar extends StatefulWidget {
  final double size;
  final int delay;

  const TwinkleStar({
    super.key,
    required this.size,
    this.delay = 0,
  });

  @override
  State<TwinkleStar> createState() => _TwinkleStarState();
}

class _TwinkleStarState extends State<TwinkleStar>
    with SingleTickerProviderStateMixin {

  late final AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    Future.delayed(
      Duration(milliseconds: widget.delay),
      () {
        if (mounted) {
          controller.repeat(reverse: true);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: Tween(begin: .2, end: 1.0).animate(controller),
      child: ScaleTransition(
        scale: Tween(begin: .7, end: 1.25).animate(controller),
        child: Icon(
          Icons.auto_awesome_rounded,
          size: widget.size,
          color: Colors.white,
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}