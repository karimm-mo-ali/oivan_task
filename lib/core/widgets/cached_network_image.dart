// ignore_for_file: must_be_immutable
import 'package:flutter/material.dart';
import 'package:oivan_task/core/helpers/extensions.dart';
import 'package:shimmer/shimmer.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theming/colors.dart';

class CachedNetworkImageUrl extends StatefulWidget {
  CachedNetworkImageUrl({
    super.key,
    required this.url,
    required this.width,
    this.height,
    this.fit,
    this.radius,
  });

  String? url;
  BoxFit? fit;
  double? width;
  double? height;
  double? radius;

  @override
  State<CachedNetworkImageUrl> createState() => _CachedNetworkImageUrlState();
}

class _CachedNetworkImageUrlState extends State<CachedNetworkImageUrl> {
  @override
  Widget build(Object context) {
    String imageUrl = widget.url == null ? "" : widget.url!;

    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.radius ?? 0),
      child:
          widget.url!.isNullOrEmpty()
              ? Image.asset(
                "assets/images/default_image.jpg",
                height: widget.height ?? 0,
                width: widget.width ?? 0,
              )
              : CachedNetworkImage(
                placeholder: (context, url) {
                  return Shimmer.fromColors(
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    child: Container(
                      width: widget.width ?? 0,
                      height: widget.height ?? 0,
                      color: Colors.white,
                    ),
                  );
                },
                imageUrl: imageUrl,
                height: widget.height ?? 0,
                width: widget.width ?? 0,
                fit: widget.fit ?? BoxFit.cover,
                errorWidget: (context, url, error) {
                  return Container(
                    height: widget.height ?? 0,
                    width: widget.width ?? 0,
                    decoration: BoxDecoration(
                      color: ColorsManager.moreLighterGray3,
                    ),
                    child: Image.asset(
                      "assets/images/Image_error.png",
                      color: ColorsManager.gray2,
                    ),
                  );
                },
              ),
    );
  }
}
