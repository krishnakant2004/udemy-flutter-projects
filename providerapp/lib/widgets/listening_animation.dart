import 'package:flutter/material.dart';

class ListeningAnimation extends StatefulWidget {
  final bool isListening;

  const ListeningAnimation({Key? key, required this.isListening}) : super(key: key);

  @override
  _ListeningAnimationState createState() => _ListeningAnimationState();
}

class _ListeningAnimationState extends State<ListeningAnimation> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _animation.addStatusListener((status) {
      if(status == AnimationStatus.completed){
        _controller.reverse();
      } else if(status == AnimationStatus.dismissed) {
        _controller.forward();
      }
    });
    if(widget.isListening){
      _controller.forward();
    }


  }

  @override
  void didUpdateWidget(covariant ListeningAnimation oldWidget) {
    if (widget.isListening != oldWidget.isListening) {
      if (widget.isListening) {
        _controller.forward();
      } else {
        _controller.stop();
        _controller.reset();
      }
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
            color:widget.isListening? Colors.blue : Colors.grey,
            shape: BoxShape.circle
        ),
      ),
    );
  }
}