import 'dart:async';
import 'dart:math';

import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:wallpaper/colors.dart';
import 'package:wallpaper/repos/http/http_request.dart';
import 'package:wallpaper/utils/event_bus.dart';

import '../models/WallpaperBean.dart';
import '../utils/common_util.dart';
import '../utils/const.dart';
import '../widget/image_view_widget.dart';
import 'detail/DetailPage.dart';

class NewPage extends StatefulWidget {
  const NewPage({super.key});

  @override
  State<NewPage> createState() => _NewPageState();
}

class _NewPageState extends State<NewPage> with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  List<String> tabs = ["Normal", "4K", "AI", "LIVE", "Bing"];
  List<WallpaperBean> items = CommonUtil.emptyList();
  late List<double> extents = [];
  late final TabController _tabController = TabController(length: tabs.length, vsync: this);

  late StreamSubscription<dynamic> _subscription;

  fetchData(String json) async {
    if (json.contains('json')) {
      items = await CommonUtil.getEncryptJsonData(json);
      extents = List<double>.generate(items.length, (int index) => Random().nextDouble() * 0.5 + 4);
    } else {
      HttpRequest.request<WallpaperBean>(JsonUrl.US_Url, (p0) => WallpaperBean.fromJson(p0)).then((value) => setState(() {
            items = value;
            extents = List<double>.generate(items.length, (int index) => Random().nextDouble() * 0.5 + 4);
          }));
    }

    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    fetchData('encrypt_3d.json');
    _subscription = EventBus().onEvent.listen((event) async {
      await Future.delayed(const Duration(milliseconds: 350));
      setState(() {
        _tabController.animateTo(event);
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    _subscription.cancel();
  }

  final RefreshController _refreshController = RefreshController(initialRefresh: false);
  List<WallpaperBean>? list = null;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    list = items..shuffle();

    return Scaffold(
        backgroundColor: AppColors.background,
        body: NestedScrollView(
          floatHeaderSlivers: true,
          body: SmartRefresher(
              enablePullDown: true,
              enablePullUp: true,
              header: const MaterialClassicHeader(),
              controller: _refreshController,
              onRefresh: _onRefresh,
              onLoading: _onLoading,
              child: MasonryGridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 5,
                  itemCount: list?.length,
                  shrinkWrap: true,
                  // 是否收缩
                  itemBuilder: (context, index) {
                    return Container(
                        height: extents.isEmpty ? 200 : extents[index] * 100,
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        child: InkWell(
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
                            child: ImageView(url: list?[index].imageUrl)));
                  })),
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return [
              SliverAppBar(
                pinned: true,
                automaticallyImplyLeading: false,
                expandedHeight: 80,
                forceElevated: innerBoxIsScrolled,
                backgroundColor: Colors.black45,
                flexibleSpace: const FlexibleSpaceBar(
                  centerTitle: false,
                  collapseMode: CollapseMode.pin,
                  titlePadding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  title: Text("New",
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'Agne',
                      )),
                  // background:Positioned.fill(child: AnimatedBackground())
                ),
              ),
              SliverAppBar(
                pinned: true,
                automaticallyImplyLeading: false,
                toolbarHeight: 0,
                collapsedHeight: 0,
                backgroundColor: Colors.black45,
                flexibleSpace: FlexibleSpaceBar(
                  collapseMode: CollapseMode.parallax,
                  titlePadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                  background: null,
                  title: ButtonsTabBar(
                    controller: _tabController,
                    backgroundColor: Colors.lightBlue,
                    unselectedBackgroundColor: Colors.black38,
                    radius: 100,
                    onTap: (index) {
                      switch (index) {
                        case 0:
                          fetchData('encrypt_3d.json');
                          break;
                        case 1:
                          fetchData('encrypt_4k.json');
                          break;
                        case 2:
                          fetchData('encrypt_ai.json');
                          break;
                        case 3:
                          fetchData('encrypt_live.json');
                          break;
                        case 4:
                          fetchData('bing');
                          break;
                      }
                    },
                    labelSpacing: 5,
                    buttonMargin: const EdgeInsets.only(left: 10, right: 10,bottom: 10),
                    unselectedLabelStyle: const TextStyle(color: Colors.white),
                    labelStyle: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                    tabs: _getTabs(tabs),
                  ),
                ),
              ),
            ];
          },
        ));
  }

  List<Widget> _getTabs(List<String> tabs) {
    List<Widget> widgets = <Widget>[];
    for (var element in tabs) {
      Tab tab = Tab(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Text(element, style: const TextStyle(color: Colors.white70)),
        ),
      );
      widgets.add(tab);
    }
    return widgets;
  }

  void _onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() {
      list = items..shuffle();
    });
    _refreshController.refreshCompleted();
  }

  void _onLoading() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _refreshController.loadComplete();
  }

  @override
  bool get wantKeepAlive => true;
}
