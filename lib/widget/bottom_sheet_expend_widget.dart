import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:wallpaper/widget/blur_widget.dart';

import '../models/WallpaperBean.dart';
import '../utils/common_util.dart';
import '../utils/download_utils.dart';
import '../utils/pub_method.dart';

class BottomSheetExpendWidget extends StatefulWidget {
  BottomSheetExpendWidget(
      {super.key,
      required this.url,
      required this.list,
      required this.onItemClick});

  String url;
  List<WallpaperBean> list;
  final Function(WallpaperBean) onItemClick;

  @override
  State<BottomSheetExpendWidget> createState() => _BottomSheetWidgetState();
}

class _BottomSheetWidgetState extends State<BottomSheetExpendWidget> {
  late double downloadProgress = 0.0;
  late double expendHeight = 100;
  late bool wallpaperSuccess = true;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Widget gridItem(content, int index) {
    return GestureDetector(
      onTap: () {
        expendHeight = 100;
        widget.onItemClick(widget.list[index]);
      },
      child: CachedNetworkImage(
        imageUrl: '${widget.list[index].imageUrl}',
        width: 110,
        height: 180,
        imageBuilder: (context, imageProvider) {
          return Container(
            decoration: BoxDecoration(
                image: DecorationImage(
                  image: imageProvider,
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(6)),
          );
        },
        placeholder: (context, url) => ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: const Align(
              child: CircularProgressIndicator(
                strokeWidth: 3,
              ),
            ),
          ),
        ),
        errorWidget: (context, url, error) => const Icon(Icons.error),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: expendHeight,
      child: BlurView(
        // decoration: BoxDecoration(
        //   borderRadius: BorderRadius.circular(20.0),
        //   gradient: LinearGradient(
        //     begin: Alignment.centerLeft,
        //     end: Alignment.centerRight,
        //     colors: [
        //       Colors.red.withOpacity(0.5),
        //       Colors.green.withOpacity(0.7),
        //       Colors.blue.withOpacity(0.6),
        //     ],
        //   ),
        // ),

        child: Column(
          children: [
            GestureDetector(
              onTap: () {
                setState(() {
                  if (expendHeight == 100) {
                    expendHeight = MediaQuery.of(context).size.height * 0.8;
                  } else {
                    expendHeight = 100;
                  }
                });
              },
              child: Container(
                color: Colors.transparent,
                child: Container(
                  height: 35,
                  width: double.infinity,
                  alignment: Alignment.center,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: const SizedBox(
                      width: 50,
                      height: 4,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 40,
              child: Row(
                children: [
                  Expanded(
                      child: GestureDetector(
                    onTap: () {
                      DownloadUtils.downloadFile(widget.url, (progress) {
                        progressUpdate(progress);
                      });
                    },
                    child: downloadProgress == 0.0 || downloadProgress == 1.0
                        ? const Icon(
                            Icons.download_for_offline,
                            size: 35,
                            color: Colors.white,
                          )
                        : Center(
                            child: CircularProgressIndicator(
                                value: downloadProgress,
                                strokeWidth: 2,
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                    Colors.white))),
                  )),
                  Expanded(
                      child: GestureDetector(
                    onTap: () {
                      PubMethodUtils.share(widget.url);
                    },
                    child: const Icon(
                      Icons.share,
                      size: 35,
                      color: Colors.white,
                    ),
                  )),
                  Expanded(
                      child: GestureDetector(
                    onTap: () {
                      setState(() {
                        wallpaperSuccess = false;
                      });
                      PubMethodUtils.setWallpaper(
                          widget.url,
                          (b) => {
                                setState(() {
                                  wallpaperSuccess = true;
                                  CommonUtil.showToast("Success ");
                                })
                              });
                    },
                    child: wallpaperSuccess
                        ? const Icon(
                            Icons.settings_overscan,
                            size: 35,
                            color: Colors.white,
                          )
                        : const Align(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 3,
                            ),
                          ),
                  ))
                ],
              ),
            ),
            Visibility(
                visible:
                    expendHeight == MediaQuery.of(context).size.height * 0.8,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
                  child: SizedBox(
                      height: MediaQuery.of(context).size.height * 0.8 - 100,
                      child: GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisSpacing: 5,
                            crossAxisSpacing: 5,
                            childAspectRatio: 0.41),
                        itemCount: 6,
                        itemBuilder: gridItem,
                      )),
                ))
          ],
        ),
      ),
    );
  }

  void progressUpdate(double progress) {
    downloadProgress = progress;
    if (downloadProgress == 1.0) {
      CommonUtil.showToast("Download success ");
    }
    setState(() {});
  }
}
