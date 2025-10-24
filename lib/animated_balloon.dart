import 'package:flutter/material.dart';

class AnimatedBalloonWidget extends StatefulWidget {
  const AnimatedBalloonWidget({super.key});

  @override
  State<AnimatedBalloonWidget> createState() => _AnimatedBalloonWidgetState();
}

class _AnimatedBalloonWidgetState extends State<AnimatedBalloonWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animationFloatUp;
  late Animation<double> _animationGrowSize;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    );

    // Animations need context for MediaQuery, so initialize them in a separate method
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _setupAnimations();
      _controller.forward();
    });
  }

  void _setupAnimations() {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double balloonHeight = screenHeight / 2;
    final double balloonWidth = screenHeight / 3;
    final double balloonBottomLocation = screenHeight - balloonHeight;

    _animationFloatUp = Tween<double>(
      begin: balloonBottomLocation,
      end: 0.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 1.0, curve: Curves.fastOutSlowIn),
      ),
    );

    _animationGrowSize = Tween<double>(
      begin: 50.0,
      end: balloonWidth,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.elasticInOut),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          margin: EdgeInsets.only(top: _animationFloatUp.value),
          width: _animationGrowSize.value,
          child: child,
        );
      },
      child: GestureDetector(
        onTap: () {
          if (_controller.isCompleted) {
            _controller.reverse();
          } else {
            _controller.forward();
          }
        },
        child: Image.asset(
          'assets/images/balloon.jpg',
          height: MediaQuery.of(context).size.height / 2,
          width: MediaQuery.of(context).size.height / 3,
        ),
      ),
    );
  }
}
