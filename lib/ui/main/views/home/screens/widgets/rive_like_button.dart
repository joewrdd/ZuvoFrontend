import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';

// Custom animated like button using Flutter animations (as fallback)
class RiveLikeButton extends StatefulWidget {
  final bool initialLiked;
  final VoidCallback? onLikeChanged;
  final double size;
  final Color? likedColor;
  final Color? unlikedColor;

  const RiveLikeButton({
    super.key,
    this.initialLiked = false,
    this.onLikeChanged,
    this.size = 24,
    this.likedColor,
    this.unlikedColor,
  });

  @override
  State<RiveLikeButton> createState() => _RiveLikeButtonState();
}

class _RiveLikeButtonState extends State<RiveLikeButton>
    with SingleTickerProviderStateMixin {
  late RxBool isLiked;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fillAnimation;

  @override
  void initState() {
    super.initState();
    isLiked = widget.initialLiked.obs;

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.5, curve: Curves.elasticOut),
      ),
    );

    _fillAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 1.0, curve: Curves.easeInOut),
      ),
    );

    if (widget.initialLiked) {
      _animationController.value = 1.0;
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleLike() {
    isLiked.value = !isLiked.value;

    if (isLiked.value) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }

    widget.onLikeChanged?.call();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: _handleLike,
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Obx(
              () => Icon(
                isLiked.value ? Icons.favorite : Icons.favorite_border,
                size: widget.size,
                color: Color.lerp(
                  widget.unlikedColor ??
                      (isDark
                          ? ConstantColors.light
                          : ConstantColors.primaryGrey),
                  widget.likedColor ??
                      (isDark ? ConstantColors.error : ConstantColors.error),
                  _fillAnimation.value,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// Advanced version with like count and better animations
class AdvancedRiveLikeButton extends StatefulWidget {
  final bool initialLiked;
  final VoidCallback? onLikeChanged;
  final double size;
  final int likeCount;
  final bool showCount;
  final Color? likedColor;
  final Color? unlikedColor;

  const AdvancedRiveLikeButton({
    super.key,
    this.initialLiked = false,
    this.onLikeChanged,
    this.size = 24,
    this.likeCount = 0,
    this.showCount = true,
    this.likedColor,
    this.unlikedColor,
  });

  @override
  State<AdvancedRiveLikeButton> createState() => _AdvancedRiveLikeButtonState();
}

class _AdvancedRiveLikeButtonState extends State<AdvancedRiveLikeButton>
    with TickerProviderStateMixin {
  late RxBool isLiked;
  late RxInt currentLikeCount;
  late AnimationController _likeController;
  late AnimationController _burstController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _burstAnimation;

  @override
  void initState() {
    super.initState();
    isLiked = widget.initialLiked.obs;
    currentLikeCount = widget.likeCount.obs;

    _likeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _burstController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _likeController, curve: Curves.elasticOut),
    );

    _burstAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _burstController, curve: Curves.easeOut));

    if (widget.initialLiked) {
      _likeController.value = 1.0;
    }
  }

  @override
  void dispose() {
    _likeController.dispose();
    _burstController.dispose();
    super.dispose();
  }

  void _handleLike() {
    isLiked.value = !isLiked.value;

    if (isLiked.value) {
      currentLikeCount.value++;
      _likeController.forward();
      _burstController.forward().then((_) {
        _burstController.reverse();
      });
    } else {
      currentLikeCount.value--;
      _likeController.reverse();
    }

    widget.onLikeChanged?.call();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleLike,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              // Burst effect
              AnimatedBuilder(
                animation: _burstAnimation,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _burstAnimation.value * 2,
                    child: Opacity(
                      opacity: 1 - _burstAnimation.value,
                      child: Container(
                        width: widget.size,
                        height: widget.size,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: (widget.likedColor ?? ConstantColors.error)
                              .withValues(alpha: 0.3),
                        ),
                      ),
                    ),
                  );
                },
              ),
              // Heart icon
              AnimatedBuilder(
                animation: _scaleAnimation,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _scaleAnimation.value,
                    child: Obx(
                      () => Icon(
                        isLiked.value ? Icons.favorite : Icons.favorite_border,
                        size: widget.size,
                        color:
                            isLiked.value
                                ? (widget.likedColor ?? ConstantColors.error)
                                : ConstantColors.grey,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          if (widget.showCount) ...[
            const SizedBox(width: 6),
            Obx(
              () => AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) {
                  return ScaleTransition(scale: animation, child: child);
                },
                child: Text(
                  currentLikeCount.value.toString(),
                  key: ValueKey(currentLikeCount.value),
                  style: TextStyle(
                    fontSize: widget.size * 0.65,
                    fontWeight: FontWeight.w600,
                    color:
                        isLiked.value
                            ? (widget.likedColor ?? ConstantColors.error)
                            : ConstantColors.grey,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/* 
OPTION 2: Using rive_animated_icon package

First, add to pubspec.yaml:
dependencies:
  rive_animated_icon: ^2.0.5

Then you can use:

import 'package:rive_animated_icon/rive_animated_icon.dart';

RiveAnimatedIcon(
  riveIcon: RiveIcon.favorite, // Check available icons in package docs
  width: 24,
  height: 24,
  color: isLiked ? Colors.red : Colors.grey,
  loopAnimation: false,
  onTap: () {
    // Handle like logic
  },
)

Available RiveIcon values (check package documentation for complete list):
- RiveIcon.home
- RiveIcon.favorite  
- RiveIcon.star
- RiveIcon.heart
- And 50+ more icons

Check the package documentation at:
https://pub.dev/packages/rive_animated_icon
*/
