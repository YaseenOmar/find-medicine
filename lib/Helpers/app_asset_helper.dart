import 'package:cached_network_image/cached_network_image.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Widgets/custom_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:find_medicine/generated/assets.dart';

mixin AppAssetHelper {
  static Widget svgImage(
    String? path_, {
    Color? color,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    Widget? placeholderBuilder,
    bool network = false,
    double opacity = 1,
  }) {
    String path = path_ ?? '';
    if (path.isEmpty) return SizedBox(width: width, height: height);

    return Opacity(
      opacity: opacity,
      child: !network
          ? SvgPicture.asset(
              path,
              width: width,
              height: height,
              fit: fit,
              colorFilter: color?.toColorFilter(),
              placeholderBuilder: placeholderBuilder != null
                  ? (_) => placeholderBuilder
                  : null,
              errorBuilder: (context, error, stackTrace) => errorImageBuilder,
            )
          : SvgPicture.network(
              path,
              width: width,
              height: height,
              fit: fit,
              colorFilter: color?.toColorFilter(),
              placeholderBuilder: placeholderBuilder != null
                  ? (_) => placeholderBuilder
                  : null,
              errorBuilder: (context, error, stackTrace) => errorImageBuilder,
            ),
    );
  }

  static Widget cachedImage(
    String? image, {
    double? width = double.infinity,
    double? height,
    Color? color,
    Widget? errorBuilder,
  }) {
    String image_ = image ?? '';
    bool svg = image_.contains('.svg');

    return !svg
        ? CachedNetworkImage(
            imageUrl: image_,
            width: width,
            height: height,
            fit: BoxFit.cover,
            color: color,
            errorWidget: (c, url, error) => errorBuilder ?? errorImageBuilder,
          )
        : svgImage(
            image_,
            width: width,
            height: height,
            color: color,
            network: true,
            placeholderBuilder: errorBuilder,
          );
  }

  static Widget cachedDecorationImage(
    String? image, {
    double? width = double.infinity,
    double? height,
    Color? color,
    Widget? errorBuilder,
    BoxFit fit = BoxFit.cover,
    BorderRadius? borderRadius,
  }) {
    final String image_ = image ?? '';
    final bool svg = image_.toLowerCase().endsWith('.svg');

    /// SVG
    if (svg) {
      return SizedBox(
        width: width,
        height: height,
        child: svgImage(
          image_,
          width: width,
          height: height,
          color: color,
          network: true,
          fit: fit,
          placeholderBuilder: CustomShimmer(
            height: height ?? 0,
            // width: width,
            // height: height,
            // borderRadius: borderRadius,
          ),
        ),
      );
    }

    /// Image
    return CachedNetworkImage(
      imageUrl: image_,
      imageBuilder: (_, provider) => Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: borderRadius,
          image: DecorationImage(
            image: provider,
            fit: fit,
            colorFilter: color != null
                ? ColorFilter.mode(color, BlendMode.srcIn)
                : null,
          ),
        ),
      ),

      /// ⭐ Shimmer Placeholder
      placeholder: (_, __) => CustomShimmer(
        width: width ?? 100,
        height: height ?? 100,
        radius: borderRadius?.topLeft.x ?? 5,
      ),

      errorWidget: (_, __, ___) => errorBuilder ?? errorImageBuilder,
    );
  }

  static Widget get errorImageBuilder {
    return Padding(padding: const EdgeInsets.all(6), child: appLogo());
  }

  static Widget appLogo({
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
  }) {
    final String logo = Assets.imagesLogo;

    if (logo.endsWith('.svg')) {
      return SvgPicture.asset(logo, width: width, height: height, fit: fit);
    }

    return Image.asset(logo, width: width, height: height, fit: fit);
  }

  // static Future<void> playAudio(String path) async {
  //   AudioCache.instance = AudioCache(prefix: '');
  //   final player = AudioPlayer();
  //
  //   try {
  //     await player.play(AssetSource(path));
  //   } catch (e) {
  //     ///
  //   }
  //   // await player.dispose();
  // }
}
