import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:shimmer/shimmer.dart';
import 'package:wallpaper/colors.dart';

import '../../models/WallpaperBean.dart';
import '../../widget/bottom_sheet_expend_widget.dart';

class DetailPage extends StatefulWidget {
  DetailPage({super.key, required this.info, required this.list});

  WallpaperBean info;
  List<WallpaperBean> list;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.list.length);
    Future.delayed(const Duration(milliseconds: 1), () {
      setState(() {
        _pageController.jumpToPage(widget.list.indexOf(widget.info));
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    var dataList = List<WallpaperBean>.from(widget.list);
    dataList.shuffle();
    return Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
            leading: IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.close)),
            title: const Text("Preview", style: TextStyle(color: Colors.white70)),
            iconTheme: const IconThemeData(color: Colors.white70),
            backgroundColor: Colors.black38),
        extendBodyBehindAppBar: true,
        extendBody: true,
        body: PhotoViewGallery.builder(
          customSize: Size(MediaQuery.of(context).size.width, MediaQuery.of(context).size.height),
          scrollPhysics: const BouncingScrollPhysics(),
          pageController: _pageController,
          builder: (BuildContext context, int index) {
            return PhotoViewGalleryPageOptions(
              imageProvider: NetworkImage(widget.list[index].imageUrl),
              initialScale: PhotoViewComputedScale.contained,
              minScale: PhotoViewComputedScale.contained,
              maxScale: PhotoViewComputedScale.covered * 1.5,
              // heroAttributes: HeroAttributes(tag: galleryItems[index].id),
            );
          },
          itemCount: widget.list.length,
          loadingBuilder: (context, progress) => ClipRect(
              child: Shimmer.fromColors(
                  baseColor: Colors.grey.shade300,
                  highlightColor: Colors.grey.shade100,
                  child: const Align(
                      child: CircularProgressIndicator(
                    strokeWidth: 3,
                    // value: double.tryParse(progress!.cumulativeBytesLoaded.toString()),
                  )))),
        ),
        bottomNavigationBar: BottomSheetExpendWidget(
            url: '${widget.info.imageUrl}',
            list: dataList,
            onItemClick: (item) => {
                  setState(() {
                    widget.info = item;
                  })
                }));
  }
}
