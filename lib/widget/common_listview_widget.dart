import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../models/WallpaperBean.dart';
import '../pages/detail/DetailPage.dart';
import 'image_view_widget.dart';

class CommonListViewWidget extends StatefulWidget {
  final List<WallpaperBean>? items;

  const CommonListViewWidget(this.items, {super.key});

  @override
  State<StatefulWidget> createState() {
    return _CommonListViewWidgetState();
  }
}

RefreshController _refreshController = RefreshController(initialRefresh: false);
List<WallpaperBean>? list;

class _CommonListViewWidgetState extends State<CommonListViewWidget> {
  @override
  Widget build(BuildContext context) {
    list = widget.items?..shuffle();
    return SmartRefresher(
      enablePullDown: true,
      enablePullUp: true,
      header: const MaterialClassicHeader(),
      controller: _refreshController,
      onRefresh: _onRefresh,
      onLoading: _onLoading,
      child: ListView.builder(
          itemCount: list?.length ?? 0,
          itemBuilder: (context, index) {
            return Card(
                color: Colors.black12,
                margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        transitionDuration: const Duration(milliseconds: 300),
                        pageBuilder: (BuildContext context, _, __) => DetailPage(info: list![index], list: list!),
                        transitionsBuilder: (BuildContext context, Animation<double> animation,
                            Animation<double> secondaryAnimation, Widget child) {
                          return SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0.0, 1.0), // 开始位置在屏幕底部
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
                      SizedBox(
                        height: 500,
                        child: ImageView(url: list?[index].imageUrl),
                      ),
                      if (list?[index].title?.isNotEmpty == true)
                        Container(
                            color: Colors.black45,
                            width: double.infinity,
                            alignment: Alignment.bottomLeft,
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  list?[index].title ?? "",
                                  style: const TextStyle(color: Colors.white60, fontSize: 15),
                                ),
                                Text(list?[index].copyright ?? "", style: const TextStyle(color: Colors.white54, fontSize: 10)),
                              ],
                            ))
                    ],
                  ),
                ));
          }),
    );
  }

  void _onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() {
      list = widget.items?..shuffle();
    });
    _refreshController.refreshCompleted();
  }

  void _onLoading() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _refreshController.loadComplete();
  }
}
