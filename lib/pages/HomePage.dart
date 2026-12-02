import 'dart:math';

import 'package:flutter/material.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:wallpaper/colors.dart';
import 'package:wallpaper/models/WallpaperBean.dart';
import 'package:wallpaper/repos/http/http_request.dart';
import 'package:wallpaper/widget/image_view_widget.dart';

import '../utils/common_util.dart';
import '../utils/const.dart';
import 'detail/DetailPage.dart';

class HomePage extends StatefulWidget {
  final Function changeTab;

  const HomePage({super.key, required this.changeTab});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with AutomaticKeepAliveClientMixin {
  final ScrollController _controller = ScrollController();
  List<WallpaperBean> threeDItems = CommonUtil.emptyList();
  List<WallpaperBean> fourKItems = CommonUtil.emptyList();
  List<WallpaperBean> aiItems = CommonUtil.emptyList();
  List<WallpaperBean> liveItems = CommonUtil.emptyList();
  List<WallpaperBean> bingItems = CommonUtil.emptyList();
  String lastImageUrl = '';

  fetchData() async {
    threeDItems = await CommonUtil.getEncryptJsonData('encrypt_3d.json');
    fourKItems = await CommonUtil.getEncryptJsonData('encrypt_4k.json');
    aiItems = await CommonUtil.getEncryptJsonData('encrypt_ai.json');
    liveItems = await CommonUtil.getEncryptJsonData('encrypt_live.json');
    HttpRequest.request<WallpaperBean>(JsonUrl.US_Url, (p0) => WallpaperBean.fromJson(p0)).then((value) => setState(() {
          bingItems = value;
        }));

    setState(() {
      lastImageUrl = threeDItems[Random().nextInt(threeDItems.length)].imageUrl;
    });
  }

  @override
  void initState() {
    super.initState();
    fetchData();
    _controller.addListener(() {
      if (_controller.position.atEdge) {
        setState(() {
          lastImageUrl = bingItems[Random().nextInt(bingItems.length)].imageUrl;
        });
      }
    });

    Future.delayed(const Duration(seconds: 5), () async {
      if (await InAppReview.instance.isAvailable()) {
        InAppReview.instance.requestReview();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
        backgroundColor: AppColors.background,
        body: CustomScrollView(controller: _controller, slivers: <Widget>[
          SliverAppBar(
            pinned: true,
            automaticallyImplyLeading: false,
            expandedHeight: 200,
            backgroundColor: Colors.black45,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: false,
              collapseMode: CollapseMode.pin,
              titlePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              title: const Text("Halo Wallpaper", style: TextStyle(color: Colors.white, fontFamily: 'Agne')),
              background: ImageView(url: lastImageUrl),
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(
              height: 40,
            ),
          ),
          SliverToBoxAdapter(
              child: _categoryTitle("Normal", () {
            widget.changeTab.call(1, 0);
          })),
          if (threeDItems.isNotEmpty) SliverToBoxAdapter(child: _buildSliverGrid(threeDItems)),
          SliverToBoxAdapter(
              child: _categoryTitle("4K", () {
            widget.changeTab.call(1, 1);
          })),
          if (fourKItems.isNotEmpty) SliverToBoxAdapter(child: _buildSliverGrid(fourKItems.sublist(0, 20))),
          SliverToBoxAdapter(
              child: _categoryTitle("Ai", () {
            widget.changeTab.call(1, 2);
          })),
          if (aiItems.isNotEmpty) SliverToBoxAdapter(child: _buildSliverGrid(aiItems.sublist(0, 20))),
          SliverToBoxAdapter(
              child: _categoryTitle("LIVE", () {
            widget.changeTab.call(1, 3);
          })),
          if (liveItems.isNotEmpty) SliverToBoxAdapter(child: _buildSliverGrid(liveItems.sublist(0, 20))),
          SliverToBoxAdapter(
              child: _categoryTitle("Bing", () {
            widget.changeTab.call(1, 4);
          })),
          if (bingItems.isNotEmpty) SliverToBoxAdapter(child: _buildSliverGrid(bingItems.sublist(0, 20))),
          SliverToBoxAdapter(
              child: _categoryTitle("Recommend", () {
            widget.changeTab.call(2, 0);
          })),
          if (bingItems.isNotEmpty) _buildSliverList(bingItems.sublist(20, bingItems.length))
        ]));
  }

  Widget _categoryTitle(String title, Function onTap) {
    return Container(
        margin: const EdgeInsets.only(left: 20, right: 10),
        child: Row(children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white70, fontSize: 25, fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          const Text('View More', style: TextStyle(color: Colors.white30, fontSize: 15)),
          IconButton(
              onPressed: () {
                onTap.call();
              },
              icon: const Icon(Icons.arrow_right, color: Colors.white60))
        ]));
  }

  Widget _buildSliverGrid(List<WallpaperBean> items) {
    return Container(
        height: 300,
        margin: const EdgeInsets.only(bottom: 20),
        child: GridView.count(
            crossAxisCount: Random().nextInt(2) + 1, // 垂直列数为1，确保单列显示
            crossAxisSpacing: 5,
            scrollDirection: Axis.horizontal,
            children: _buildItems(items)));
  }

  SliverList _buildSliverList(List<WallpaperBean> items) {
    return SliverList(
        delegate: SliverChildBuilderDelegate(
      (BuildContext context, num index) {
        return _buildItem(index.toInt(), items, showSummary: true);
      },
      childCount: items.length,
    ));
  }

  _buildItems(List<WallpaperBean> items) {
    List<Widget> widgets = [];
    for (int i = 0; i < items.length; i++) {
      widgets.add(_buildItem(i, items));
    }
    return widgets;
  }

  _buildItem(int index, List<WallpaperBean> items, {bool showSummary = false}) {
    return Container(
        height: 300,
        margin: const EdgeInsets.all(5),
        child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                PageRouteBuilder(
                  transitionDuration: const Duration(milliseconds: 300),
                  pageBuilder: (BuildContext context, _, __) => DetailPage(info: items[index], list: items),
                  transitionsBuilder:
                      (BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child) {
                    return SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0.0, 1.0),
                        // 开始位置在屏幕底部
                        end: Offset.zero, // 结束位置在屏幕原点
                      ).animate(animation),
                      child: child,
                    );
                  },
                ),
              );
            },
            child: Stack(
              alignment: Alignment.bottomLeft,
              children: [
                ImageView(url: items[index].imageUrl),
                if (showSummary && items[index].title?.isNotEmpty == true)
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                          width: double.infinity,
                          color: Colors.black45,
                          padding: const EdgeInsets.only(left: 10, top: 10),
                          child: Text(
                            items[index].title ?? '',
                            style: const TextStyle(color: Colors.white60, fontSize: 15),
                          )),
                      Container(
                          width: double.infinity,
                          decoration: const BoxDecoration(
                              color: Colors.black45, borderRadius: BorderRadiusDirectional.vertical(bottom: Radius.circular(8))),
                          padding: const EdgeInsets.only(left: 10, bottom: 10),
                          child: Text(
                            '-${items[index].copyright}',
                            style: const TextStyle(color: Colors.white54, fontSize: 10),
                          ))
                    ],
                  )
              ],
            )));
  }

  @override
  bool get wantKeepAlive => true;
}
