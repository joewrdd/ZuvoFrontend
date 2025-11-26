import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:micro_loaders/widgets/dual_dot_loader.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/utils/shimmers/shimmer.dart';

class CustomCircularImage extends StatefulWidget {
  const CustomCircularImage({
    super.key,
    this.fit = BoxFit.cover,
    required this.image,
    this.isNetworkImage = false,
    this.overlayColor,
    this.backgroundColor,
    this.width = 55,
    this.height = 55,
    this.padding = ConstantSizes.sm,
    this.radius = 100,
    this.circularRadius = 100,
    this.useImageColors = false,
    this.blurIntensity = 5.0,
    this.imageWidth,
    this.imageHeight,
  });

  final BoxFit? fit;
  final String image;
  final bool isNetworkImage;
  final Color? overlayColor;
  final Color? backgroundColor;
  final double width, height, padding, radius, circularRadius;
  final bool useImageColors;
  final double blurIntensity;
  final double? imageWidth;
  final double? imageHeight;
  @override
  State<CustomCircularImage> createState() => _CustomCircularImageState();
}

class _CustomCircularImageState extends State<CustomCircularImage> {
  Color? _dominantColor;
  Color? _secondaryColor;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    if (widget.useImageColors) {
      _extractColors();
    } else {
      _isLoading = false;
    }
  }

  @override
  void didUpdateWidget(CustomCircularImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.image != oldWidget.image ||
        widget.useImageColors != oldWidget.useImageColors ||
        widget.isNetworkImage != oldWidget.isNetworkImage) {
      if (widget.useImageColors) {
        setState(() {
          _isLoading = true;
        });
        _extractColors();
      } else {
        setState(() {
          _dominantColor = null;
          _secondaryColor = null;
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _extractColors() async {
    try {
      Uint8List bytes;

      if (widget.isNetworkImage) {
        setState(() {
          _dominantColor = _getColorFromImageName(widget.image);
          _secondaryColor = _dominantColor?.withValues(alpha: 0.7);
          _isLoading = false;
        });
        return;
      }

      final ByteData data = await rootBundle.load(widget.image);
      bytes = data.buffer.asUint8List();

      final img.Image? decodedImage = img.decodeImage(bytes);
      if (decodedImage == null) {
        _setFallbackColors();
        return;
      }

      final colors = <Color>[];
      final width = decodedImage.width;
      final height = decodedImage.height;

      final samplePoints = [
        [width ~/ 2, height ~/ 2],
        [width ~/ 4, height ~/ 4],
        [3 * width ~/ 4, height ~/ 4],
        [width ~/ 4, 3 * height ~/ 4],
        [3 * width ~/ 4, 3 * height ~/ 4],
      ];

      for (final point in samplePoints) {
        final pixel = decodedImage.getPixel(point[0], point[1]);
        final color = Color.fromARGB(
          pixel.a.toInt(),
          pixel.r.toInt(),
          pixel.g.toInt(),
          pixel.b.toInt(),
        );
        colors.add(color);
      }

      Color dominantColor = colors.first;
      double maxSaturation = 0;

      for (final color in colors) {
        final hsl = HSLColor.fromColor(color);
        if (hsl.saturation > maxSaturation) {
          maxSaturation = hsl.saturation;
          dominantColor = color;
        }
      }

      setState(() {
        _dominantColor = dominantColor;
        _secondaryColor =
            HSLColor.fromColor(dominantColor)
                .withSaturation(
                  (HSLColor.fromColor(dominantColor).saturation * 0.7),
                )
                .withLightness(
                  (HSLColor.fromColor(dominantColor).lightness * 0.8),
                )
                .toColor();
        _isLoading = false;
      });
    } catch (e) {
      _setFallbackColors();
    }
  }

  void _setFallbackColors() {
    setState(() {
      _dominantColor = _getColorFromImageName(widget.image);
      _secondaryColor = _dominantColor?.withValues(alpha: 0.7);
      _isLoading = false;
    });
  }

  Color _getColorFromImageName(String imagePath) {
    final path = imagePath.toLowerCase();
    if (path.contains('red')) return Colors.red;
    if (path.contains('blue')) return Colors.blue;
    if (path.contains('green')) return Colors.green;
    if (path.contains('yellow')) return Colors.yellow;
    if (path.contains('purple')) return Colors.purple;
    if (path.contains('orange')) return Colors.orange;
    if (path.contains('pink')) return Colors.pink;
    if (path.contains('icon') || path.contains('logo')) {
      return ConstantColors.primary;
    }

    return ConstantColors.primary;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.useImageColors && _isLoading) {
      return Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: Colors.grey.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(widget.circularRadius),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(6.0),
            child: CircleDualDotsLoader(
              dotColor: ConstantColors.primary,
              size: 12.5,
              color: ConstantColors.primary,
              duration: 2000,
            ),
          ),
        ),
      );
    }

    final backgroundColor =
        widget.useImageColors
            ? (_dominantColor ?? ConstantColors.primary)
            : (widget.backgroundColor ?? ConstantColors.white);

    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.circularRadius),
        gradient:
            widget.useImageColors && _dominantColor != null
                ? RadialGradient(
                  center: Alignment.center,
                  radius: 1.5,
                  colors: [
                    _dominantColor!.withValues(alpha: 0.8),
                    (_secondaryColor ?? _dominantColor!).withValues(alpha: 0.6),
                    _dominantColor!.withValues(alpha: 0.4),
                    _dominantColor!.withValues(alpha: 0.2),
                  ],
                  stops: const [0.0, 0.4, 0.7, 1.0],
                )
                : null,
        color: widget.useImageColors ? null : backgroundColor,
        boxShadow:
            widget.useImageColors && _dominantColor != null
                ? [
                  BoxShadow(
                    color: _dominantColor!.withValues(alpha: 0.3),
                    blurRadius: widget.blurIntensity,
                    spreadRadius: 2,
                    offset: const Offset(0, 2),
                  ),
                ]
                : null,
      ),
      child: Padding(
        padding: EdgeInsets.all(widget.padding),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(widget.radius),
          child:
              widget.isNetworkImage
                  ? Builder(
                    builder: (context) {
                      final validUrl = HelperFunctions.getValidImageUrl(
                        widget.image,
                      );
                      if (validUrl == null) {
                        return Container(
                          color: Colors.grey[600],
                          child: Icon(
                            Icons.image_not_supported_outlined,
                            color: Colors.grey[400],
                            size: widget.width * 0.4,
                          ),
                        );
                      }
                      return CachedNetworkImage(
                        imageUrl: validUrl,
                        fit: widget.fit ?? BoxFit.cover,
                        width: widget.imageWidth,
                        height: widget.imageHeight,
                        color: widget.overlayColor,
                        placeholder:
                            (context, url) => CircularShimmerEffect(
                              radius: (widget.width - widget.padding * 2) / 2,
                            ),
                        errorWidget:
                            (context, url, error) => Container(
                              color: Colors.grey[600],
                              child: Icon(
                                Icons.image_not_supported_outlined,
                                color: Colors.grey[400],
                                size: widget.width * 0.4,
                              ),
                            ),
                      );
                    },
                  )
                  : Image(
                    fit: widget.fit,
                    width: widget.imageWidth,
                    height: widget.imageHeight,
                    image: AssetImage(widget.image) as ImageProvider,
                    color: widget.overlayColor,
                  ),
        ),
      ),
    );
  }
}
