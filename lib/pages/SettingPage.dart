import 'dart:io';

import 'package:flutter/material.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:lottie/lottie.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:wallpaper/colors.dart';
import 'package:wallpaper/pages/WebViewPage.dart';
import 'package:wallpaper/widget/animated_background_widget.dart';

import '../widget/particle/particle_widget.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> with AutomaticKeepAliveClientMixin {
  String versionName = "";
  Color topBackgroundColor = Colors.black38;
  Color bottomBackgroundColor = Colors.black87.withOpacity(0.6);

  Future<void> _getAppVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      // 假设你想在UI中显示版本号
      versionName = "v${packageInfo.version}";
    });
  }

  @override
  void initState() {
    super.initState();
    _getAppVersion();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
        appBar: AppBar(
            title: const Text("", style: TextStyle(color: Colors.white70)),
            automaticallyImplyLeading: false,
            iconTheme: const IconThemeData(color: Colors.white70),
            backgroundColor: Colors.transparent),
        extendBodyBehindAppBar: true,
        body: Stack(
          children: [
            const AnimatedBackground(),
            const Positioned.fill(child: ParticlesWidget(30)),
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                Container(
                  width: double.infinity,
                  height: MediaQuery.of(context).size.height / 3.5,
                  decoration: BoxDecoration(
                      color: topBackgroundColor,
                      borderRadius: const BorderRadius.only(bottomRight: Radius.circular(50), bottomLeft: Radius.circular(50))),
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: SizedBox(
                      width: 200,
                      height: 200,
                      child: Lottie.asset(
                        'assets/animaltion.json',
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height / 1.4,
                decoration: const BoxDecoration(color: Colors.transparent),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height / 1.4,
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                    color: bottomBackgroundColor,
                    borderRadius: const BorderRadius.only(topLeft: Radius.circular(50), topRight: Radius.circular(50))),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                      decoration: BoxDecoration(
                          color: AppColors.background.withOpacity(0.3),
                          borderRadius: const BorderRadius.all(Radius.circular(30))),
                      child: Column(
                        children: [
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                PageRouteBuilder(
                                  transitionDuration: const Duration(milliseconds: 300),
                                  pageBuilder: (BuildContext context, _, __) => const WebViewPage(
                                    title: "Privacy Policy",
                                    url: "https://sites.google.com/view/haloprivacy",
                                  ),
                                  transitionsBuilder: (BuildContext context, Animation<double> animation,
                                      Animation<double> secondaryAnimation, Widget child) {
                                    return SlideTransition(
                                      position: Tween<Offset>(
                                        begin: const Offset(0.0, 1.0),
                                        end: Offset.zero,
                                      ).animate(animation),
                                      child: child,
                                    );
                                  },
                                ),
                              );
                            },
                            child: const SizedBox(
                              height: 50,
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.privacy_tip_outlined,
                                    color: Colors.white,
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Text("Privacy Policy", style: TextStyle(color: Colors.white))
                                ],
                              ),
                            ),
                          ),
                          Divider(height: 0.5, color: Colors.grey.withAlpha(20)),
                          InkWell(
                            onTap: () {
                              Share.share(
                                  'check out my website https://apps.apple.com/cn/app/halo-wallpaper/id6499066141?l=zh-cn');
                            },
                            child: const SizedBox(
                              height: 50,
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.share,
                                    color: Colors.white,
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Text("Share", style: TextStyle(color: Colors.white))
                                ],
                              ),
                            ),
                          ),
                          Divider(height: 0.5, color: Colors.grey.withAlpha(20)),
                          InkWell(
                            onTap: () {
                              _sendMail();
                            },
                            child: const SizedBox(
                              height: 50,
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.feedback_outlined,
                                    color: Colors.white,
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Text(
                                    "Feedback",
                                    style: TextStyle(color: Colors.white),
                                  )
                                ],
                              ),
                            ),
                          ),
                          Divider(height: 0.5, color: Colors.grey.withAlpha(20)),
                          InkWell(
                              onTap: () async {
                                if (await InAppReview.instance.isAvailable()) {
                                  InAppReview.instance.openStoreListing(appStoreId: "6499066141");
                                }
                              },
                              child: const SizedBox(
                                  height: 50,
                                  child: Row(children: [
                                    Icon(
                                      Icons.rate_review_outlined,
                                      color: Colors.white,
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text("Rate App", style: TextStyle(color: Colors.white)),
                                  ]))),
                          Divider(height: 0.5, color: Colors.grey.withAlpha(20)),
                          InkWell(
                            onTap: () {
                              // PubMethodUtils.feedback();
                            },
                            child: SizedBox(
                              height: 50,
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.info_outline,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  const Expanded(child: Text("Version", style: TextStyle(color: Colors.white))),
                                  Text(versionName, style: const TextStyle(color: Colors.white))
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ));
  }

  _sendMail() async {
    String subject = 'Halo-Wallpaper';
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String body = 'Platform: ${Platform.operatingSystem}%0D%0A'
            'Version: ${packageInfo.version}%0D%0A'
            'PlatformVersion: ${Platform.operatingSystemVersion}%0D%0A'
            'Language: ${Platform.localeName}%0D%0A'
            'BuildNumber: ${packageInfo.buildNumber}%0D%0A'
            'CreateTime: ${HttpDate.format(DateTime.timestamp())}%0D%0A'
        // 'Content: ${textController.text}%0D%0A'
        .replaceAll(' ', '%20');
    String url = 'mailto:waitinghc@gmail.com?body=$body&subject=$subject';
    await launchUrlString(url);
  }

  @override
  bool get wantKeepAlive => true;
}
