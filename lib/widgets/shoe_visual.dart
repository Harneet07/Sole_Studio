// lib/widgets/shoe_visual.dart
import 'package:flutter/material.dart';
import '../models/shoe_model.dart';

class ShoeVisual extends StatefulWidget {
  final Shoe shoe;
  final int colorIndex;
  final bool small;

  const ShoeVisual({
    super.key,
    required this.shoe,
    required this.colorIndex,
    this.small = false,
  });

  @override
  State<ShoeVisual> createState() => _ShoeVisualState();
}

class _ShoeVisualState extends State<ShoeVisual>
    with SingleTickerProviderStateMixin {
  late AnimationController _floatController;
  late Animation<double> _floatAnim;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    )..repeat(reverse: true);
    _floatAnim = Tween<double>(begin: -6.0, end: 6.0).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.shoe.images.isEmpty) {
      return const Center(child: Icon(Icons.broken_image, color: Colors.grey));
    }

    final imagePath = 'assets/images/shoes/${widget.shoe.images.first.trim()}';

    if (widget.small) {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Image.asset(
          imagePath,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.image_not_supported, color: Colors.grey),
        ),
      );
    }

    return AnimatedBuilder(
      animation: _floatAnim,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _floatAnim.value),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Shadow below shoe
              Positioned(
                bottom: 20,
                child: Transform(
                  transform: Matrix4.identity()..scale(1.0, 0.2),
                  alignment: Alignment.center,
                  child: Container(
                    width: 200,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(
                              (100 - (_floatAnim.value + 6) * 5).toInt()),
                          blurRadius: 15,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Shoe Image
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Hero(
                  tag: 'shoe_${widget.shoe.id}',
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) =>
                        const Center(child: Icon(Icons.image_not_supported, color: Colors.grey, size: 80)),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
