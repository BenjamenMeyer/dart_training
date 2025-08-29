import 'dart:math';

import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _HomePageState();
  }
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  double _radius = 100;

  final Tween<double> _backgroundScale = Tween<double>(
    begin: 0.0,
    end: 1.0,
  );

  AnimationController? _starIconAnimationController;

  @override
  void initState() {
    _starIconAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(
        seconds: 5,
      ),
    );
    _starIconAnimationController!.repeat();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              _pageBackground(),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _circularAnimationButton(),
                  _starIcon(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pageBackground() {
    return TweenAnimationBuilder(
        tween: _backgroundScale,
        curve: Curves.easeInCubic,
        duration: Duration(seconds: 4),
        builder: (_context, double _scale, _child) {
          return Transform.scale(
            scale: _scale,
            child: _child,
          );
        },
      child: Container(
        color: Colors.blue,
      )
    );
  }

  Widget _circularAnimationButton() {
    return Center(
      child: GestureDetector(
        onTap: () {
          setState(
            () {
              if (_radius == 200) {
                _radius = 100;
              } else {
                _radius = 200;
              }
            }
          );
        },
        child: AnimatedContainer(
          duration: Duration(
            seconds: 3,
          ),
          curve: Curves.fastLinearToSlowEaseIn,
          width: _radius,
          height: _radius,
          decoration: BoxDecoration(
            color: Colors.lime,
            borderRadius: BorderRadius.circular(100),
          ),
          child: const Center(
            child: Text(
              "Basic",
              style: TextStyle(
                color: Colors.deepPurpleAccent,
                fontSize: 30,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _starIcon() {
    return AnimatedBuilder(
      animation: _starIconAnimationController!.view,
      builder: (_context, _child) {
        return Transform.rotate(
          angle: _starIconAnimationController!.value * 2 * pi,
          child: _child,
        );
      },
      child: const Icon(
        Icons.star,
        size: 100,
        color: Colors.white,
      ),
    );
  }
}