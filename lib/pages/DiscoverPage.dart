import 'package:flutter/material.dart';
import 'package:wallpaper/colors.dart';
import 'package:wallpaper/repos/http/http_request.dart';
import 'package:wallpaper/utils/const.dart';

import '../models/WallpaperBean.dart';
import '../utils/common_util.dart';
import '../widget/common_listview_widget.dart';

class DiscoverPage extends StatefulWidget {
  const DiscoverPage({super.key});

  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage> with AutomaticKeepAliveClientMixin {
  List<WallpaperBean> items = CommonUtil.emptyList();
  String discover_country = 'China';

  fetchData({required String url}) {
    setState(() {});
    HttpRequest.request<WallpaperBean>(url, (p0) => WallpaperBean.fromJson(p0)).then((value) => setState(() {
          items = value;
        }));
  }

  @override
  void initState() {
    super.initState();
    fetchData(url: JsonUrl.CN_Url);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
        backgroundColor: AppColors.background,
        body: NestedScrollView(
          floatHeaderSlivers: true,
          body: CommonListViewWidget(items),
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return [
              SliverAppBar(
                pinned: true,
                automaticallyImplyLeading: false,
                expandedHeight: 80,
                actions: [
                  PopupMenuButton(
                      onSelected: (value) {
                        switch (value) {
                          case 'CN':
                            discover_country = 'China';
                            fetchData(url: JsonUrl.CN_Url);
                            break;
                          case 'US':
                            discover_country = 'America';
                            fetchData(url: JsonUrl.US_Url);
                            break;
                          case 'JP':
                            discover_country = 'Japan';
                            fetchData(url: JsonUrl.JP_Url);
                            break;
                          case 'DE':
                            discover_country = 'Germany';
                            fetchData(url: JsonUrl.DE_Url);
                            break;
                          case 'CA':
                            discover_country = 'Canada';
                            fetchData(url: JsonUrl.CA_Url);
                            break;
                          case 'GB':
                            discover_country = 'England';
                            fetchData(url: JsonUrl.GB_Url);
                            break;
                          case 'IN':
                            discover_country = 'India';
                            fetchData(url: JsonUrl.IN_Url);
                            break;
                          case 'FR':
                            discover_country = 'France';
                            fetchData(url: JsonUrl.FR_Url);
                            break;
                          case 'IT':
                            discover_country = 'Italy';
                            fetchData(url: JsonUrl.IT_Url);
                            break;
                        }
                      },
                      itemBuilder: (context) {
                        return [
                          const PopupMenuItem(
                            value: 'CN',
                            child: Text("China"),
                          ),
                          const PopupMenuItem(
                            value: 'US',
                            child: Text("America"),
                          ),
                          const PopupMenuItem(
                            value: 'JP',
                            child: Text("Japan"),
                          ),
                          const PopupMenuItem(
                            value: 'DE',
                            child: Text("Germany"),
                          ),
                          const PopupMenuItem(
                            value: 'CA',
                            child: Text("Canada"),
                          ),
                          const PopupMenuItem(
                            value: 'GB',
                            child: Text("England"),
                          ),
                          const PopupMenuItem(
                            value: 'IN',
                            child: Text("India"),
                          ),
                          const PopupMenuItem(
                            value: 'FR',
                            child: Text("France"),
                          ),
                          const PopupMenuItem(
                            value: 'IT',
                            child: Text("Italy"),
                          ),
                        ];
                      })
                ],
                forceElevated: innerBoxIsScrolled,
                backgroundColor: Colors.black45,
                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: false,
                  collapseMode: CollapseMode.pin,
                  titlePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  title: Text("Discover-$discover_country", style: const TextStyle(color: Colors.white, fontFamily: 'Agne')),
                  // background: ImageView(url: items.first.imageUrl),
                ),
              ),
            ];
          },
        ));
  }

  @override
  bool get wantKeepAlive => true;
}
