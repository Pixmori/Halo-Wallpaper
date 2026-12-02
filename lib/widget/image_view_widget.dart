import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ImageView extends StatefulWidget {
  final String? url;

  const ImageView({super.key, required this.url});

  @override
  State<StatefulWidget> createState() => _ImageViewState();
}

class _ImageViewState extends State<ImageView> {
  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: "${widget.url}",
      width: double.infinity,
      height: 300,
      imageBuilder: (context, imageProvider) {
        return Container(
          decoration: BoxDecoration(
              borderRadius: const BorderRadiusDirectional.all(Radius.circular(8)),
              image: DecorationImage(
                image: imageProvider,
                fit: BoxFit.cover,
              )),
        );
      },
      placeholder: (context, url) => Shimmer.fromColors(
        baseColor: Colors.grey.shade400,
        enabled: true,
        highlightColor: Colors.grey.shade100,
        child: const Align(
          child: CircularProgressIndicator(
            strokeWidth: 3,
          ),
        ),
      ),
      errorWidget: (context, url, error) => const Icon(Icons.error),
    );
  }
}
