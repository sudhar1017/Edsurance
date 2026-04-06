import 'package:carousel_slider/carousel_slider.dart';
import 'package:edsurance_app/controller/module_controller.dart';
import 'package:edsurance_app/shared_preference/shared_preference.dart';
import 'package:edsurance_app/theme_colors/colors.dart';

import 'package:edsurance_app/widgets/network_lottie.dart';
import 'package:edsurance_app/widgets/search_field_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart'
    as smooth_page_indicator;
import 'config/api_endpoints.dart';
import 'controller/Notification_controller.dart';
import 'controller/information_controller.dart';
import 'core/app_update/app_update_checker.dart' as AppUpdateChecker;
import 'core/utils/dialog.dart';
import 'core/utils/navigation_helper.dart';
import 'model_class/banner_model.dart';
import 'model_class/complementary_model.dart';
import 'model_class/module_list_model.dart';
import 'model_class/notification_model.dart';

class HomePageView extends StatefulWidget {
  const HomePageView({super.key});

  @override
  State<HomePageView> createState() => _HomePageViewState();
}

class _HomePageViewState extends State<HomePageView> {
  int index = 0;
  int selectIndex = 0;
  TextEditingController searchController = TextEditingController();
  late ModuleListController _moduleListController;

  List<String> spoken = ['SPOKEN ENGLISH', 'SPOKEN HINDI'];
  List<String> spokenIcon = [
    'assets/icons/SPoken English.svg',
    'assets/icons/Spoken Hindi.svg',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      print('init...');
      AppUpdateChecker.checkAppVersion(context);
      context.read<NotificationController>().fetchNotification();
      _moduleListController.initConnectivity(context);
      _moduleListController.fetchComplementaryList();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    print('didchange...');
    _moduleListController = context.read<ModuleListController>();
  }

  @override
  void dispose() {
    searchController.dispose();
    _moduleListController.connectionCancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return SafeArea(
      child: Scaffold(
        body: Selector<
          ModuleListController,
          ({bool isConnected, bool isLoading})
        >(
          selector:
              (BuildContext, value) => (
                isConnected: value.isConnected,
                isLoading: value.isLoading,
              ),
          builder: (BuildContext context, data, Widget? child) {
            return data.isConnected
                ? (data.isLoading
                    ? Center(child: CircularProgressIndicator())
                    : SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Selector<InformationController, String?>(
                                  selector: (BuildContext, value) => value.name,
                                  builder: (
                                    BuildContext context,
                                    name,
                                    Widget? child,
                                  ) {
                                    return Text(
                                      'Hi👋${name == null ? UserPreferences.name : name}',
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Themes.themeColor,
                                      ),
                                    );
                                  },
                                ),

                                IconButton(
                                  onPressed: () async {
                                    await UserPreferences.saveNotificationState(
                                      false,
                                    );
                                    context.push('/notification');
                                  },
                                  icon: Stack(
                                    children: [
                                      const Icon(
                                        Icons.notifications_none,
                                        size: 30,
                                      ),
                                      Selector<
                                        NotificationController,
                                        ({
                                          List<NotificationModel> notification,
                                          bool notificationView,
                                          bool isClick,
                                        })
                                      >(
                                        selector:
                                            (BuildContext, value) => (
                                              notification: value.notification,
                                              notificationView:
                                                  value.notificationView,
                                              isClick: value.isClick,
                                            ),
                                        builder: (
                                          BuildContext context,
                                          ({
                                            bool isClick,
                                            List<NotificationModel>
                                            notification,
                                            bool notificationView,
                                          })
                                          data,
                                          Widget? child,
                                        ) {
                                          if (data.notification.isNotEmpty &&
                                              data.notificationView &&
                                              data.isClick) {
                                            return Positioned(
                                              right: 0,

                                              child: Container(
                                                width: 10,
                                                height: 8,
                                                decoration: BoxDecoration(
                                                  color: Colors.red,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                            );
                                          }

                                          return SizedBox.shrink();
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              margin: EdgeInsets.only(top: 5.0),
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(
                                      alpha: 0.1,
                                    ), // Light shadow
                                    spreadRadius: 1,
                                    blurRadius: 5,
                                    offset: Offset(0, 2), // Shadow position
                                  ),
                                ],
                              ),
                              child: SearchFieldCustom(
                                onChanged: (value) {
                                  if (value.isNotEmpty) {
                                    context
                                        .read<ModuleListController>()
                                        .fetchSearchModuleList(value, 'module');
                                  } else {
                                    context
                                        .read<ModuleListController>()
                                        .fetchModuleList(page: 6);
                                  }
                                },
                                searchController: searchController,
                                icon: Icons.tune,
                              ),
                            ),

                            Selector<ModuleListController, List<BannerModel>>(
                              selector:
                                  (BuildContext, controller) =>
                                      controller.banner,
                              builder: (
                                BuildContext context,
                                banner,
                                Widget? child,
                              ) {
                                if (banner.isNotEmpty) {
                                  return Padding(
                                    padding: EdgeInsets.only(
                                      top: height * 0.02,
                                    ),
                                    child: Stack(
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ), // Apply to the whole slider
                                          child: CarouselSlider(
                                            items:
                                                banner
                                                    .map(
                                                      (values) => ClipRRect(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              10,
                                                            ), // Adjust radius as needed
                                                        child: Image.network(
                                                          '${ApiEndPoints.baseUrl}/${values.image}',
                                                          width: width,
                                                          fit:
                                                              BoxFit
                                                                  .fill, // Optional: to cover the space nicely
                                                        ),
                                                      ),
                                                    )
                                                    .toList(),
                                            options: CarouselOptions(
                                              height: height * 0.18,
                                              aspectRatio: 16 / 9,
                                              viewportFraction: 1.0,
                                              enableInfiniteScroll: true,
                                              reverse: false,
                                              autoPlay: true,
                                              onPageChanged: (ind, reason) {
                                                setState(() {
                                                  index = ind;
                                                });
                                              },
                                              autoPlayInterval: Duration(
                                                seconds: 3,
                                              ),
                                              autoPlayAnimationDuration:
                                                  Duration(milliseconds: 600),
                                              autoPlayCurve:
                                                  Curves.fastOutSlowIn,
                                              enlargeCenterPage: false,
                                              scrollDirection: Axis.horizontal,
                                            ),
                                          ),
                                        ),

                                        Positioned(
                                          left: width * 0.4,
                                          bottom: height * 0.01,
                                          child: smooth_page_indicator.AnimatedSmoothIndicator(
                                            activeIndex: index,
                                            count: banner.length,
                                            effect:
                                                smooth_page_indicator.WormEffect(
                                                  dotColor: Colors.white,
                                                  dotHeight: 8.0,
                                                  dotWidth: 8.0,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }

                                return SizedBox.shrink();
                              },
                            ),

                            Selector<
                              ModuleListController,
                              ({List<ModuleListModel> modules, bool noMeeting})
                            >(
                              selector:
                                  (BuildContext, value) => (
                                    modules: value.modules,
                                    noMeeting: value.noMeeting,
                                  ),
                              builder: (
                                BuildContext context,
                                data,
                                Widget? child,
                              ) {
                                if (data.modules.isNotEmpty && data.noMeeting) {
                                  return Padding(
                                    padding: EdgeInsets.only(
                                      top: height * 0.02,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text(
                                          "Modules",
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            context.push('/seeAll');
                                          },
                                          child: const Text(
                                            "See All",
                                            style: TextStyle(
                                              color: Colors.blue,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }

                                return SizedBox.shrink();
                              },
                            ),
                            Selector<
                              ModuleListController,
                              ({
                                List<ModuleListModel> modules,
                                bool noMeeting,
                                bool noData,
                                bool noModule,
                              })
                            >(
                              selector:
                                  (BuildContext, value) => (
                                    modules: value.modules,
                                    noMeeting: value.noMeeting,
                                    noData: value.noData,
                                    noModule: value.noModule,
                                  ),
                              builder: (
                                BuildContext context,
                                data,
                                Widget? child,
                              ) {
                                if (data.noMeeting) {
                                  return data.modules.isNotEmpty
                                      ? GridView.builder(
                                        padding: const EdgeInsets.only(
                                          top: 10.0,
                                        ),
                                        itemCount: data.modules.length,
                                        shrinkWrap: true,
                                        physics: NeverScrollableScrollPhysics(),
                                        gridDelegate:
                                            SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisSpacing: 15.0,
                                              crossAxisCount: 3,
                                              mainAxisExtent: height * 0.15,
                                            ),
                                        itemBuilder: (context, index) {
                                          var moduleData = data.modules[index];

                                          return GestureDetector(
                                            onTap: () async {
                                              if (await UserPreferences.checkPaidStatus()) {
                                                DialogBox.showPremiumDialog(
                                                  context,
                                                );
                                              } else {
                                                if (moduleData.moduleName
                                                    .toLowerCase()
                                                    .contains('support')) {
                                                  context.push('/support');
                                                } else {
                                                  moduleNavigate(
                                                    context: context,
                                                    type: moduleData.moduleType,
                                                    moduleName:
                                                        moduleData.moduleName,
                                                    page: 'bottomNavigate',
                                                  );
                                                }
                                              }
                                            },
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Container(
                                                  height: height * 0.08,
                                                  width: width * 0.3,
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        Themes
                                                            .containerTopColor,
                                                        Themes
                                                            .containerTopColor,
                                                        Themes
                                                            .containerEndColor,
                                                      ],
                                                      begin:
                                                          Alignment.topCenter,
                                                      end:
                                                          Alignment
                                                              .bottomCenter,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10.0,
                                                        ),
                                                    boxShadow: [
                                                      // Top shadow (Original: Colors.black.withValues(alpha: 0.7))
                                                      BoxShadow(
                                                        color: Colors.black
                                                            .withValues(
                                                              alpha:
                                                                  0.6, // Alpha value for 70% opacity
                                                            ),
                                                        blurRadius: 3,
                                                        offset: Offset(
                                                          0,
                                                          -4,
                                                        ), // negative Y offset = shadow on top
                                                      ),
                                                      // Right shadow (Original: Colors.black.withValues(alpha: 0.7))
                                                      BoxShadow(
                                                        color: Colors.black
                                                            .withValues(
                                                              alpha:
                                                                  0.6, // Alpha value for 70% opacity
                                                            ),
                                                        blurRadius: 3,
                                                        offset: Offset(
                                                          4,
                                                          0,
                                                        ), // positive X offset = shadow on right
                                                      ),
                                                    ],
                                                  ),
                                                  child: Center(
                                                    child: SizedBox(
                                                      height:
                                                          height *
                                                          0.05, // icon size
                                                      width:
                                                          width *
                                                          0.1, // icon size
                                                      child: SvgPicture.network(
                                                        '${ApiEndPoints.baseUrl}/${moduleData.moduleIcon}',
                                                        fit: BoxFit.cover,
                                                        colorFilter:
                                                            const ColorFilter.mode(
                                                              Colors.white,
                                                              BlendMode.srcIn,
                                                            ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                    top: height * 0.004,
                                                  ),
                                                  child: Text(
                                                    moduleData.moduleName,
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      )
                                      : Padding(
                                        padding: EdgeInsets.only(
                                          top: height * 0.08,
                                        ),
                                        child: Align(
                                          alignment: Alignment.center,
                                          child:
                                              data.noData
                                                  ? Text('No Results found...')
                                                  : data.noModule
                                                  ? Padding(
                                                    padding: EdgeInsets.only(
                                                      top: height * 0.2,
                                                    ),
                                                    child: Text(
                                                      'No Modules available...',
                                                    ),
                                                  )
                                                  : Padding(
                                                    padding: EdgeInsets.only(
                                                      top: height * 0.2,
                                                    ),
                                                    child:
                                                        CircularProgressIndicator(),
                                                  ),
                                        ),
                                      );
                                }
                                return SizedBox.shrink();
                              },
                            ),

                            Selector<
                              ModuleListController,
                              List<ModuleListModel>
                            >(
                              selector: (BuildContext, value) => value.meeting,
                              builder: (
                                BuildContext context,
                                data,
                                Widget? child,
                              ) {
                                if (data.isNotEmpty) {
                                  return Padding(
                                    padding: EdgeInsets.only(
                                      top: height * 0.02,
                                    ),
                                    child: const Text(
                                      "Live Interaction",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  );
                                }
                                return SizedBox.shrink();
                              },
                            ),
                            Selector<
                              ModuleListController,
                              List<ModuleListModel>
                            >(
                              selector: (BuildContext, value) => value.meeting,
                              builder: (
                                BuildContext context,
                                data,
                                Widget? child,
                              ) {
                                if (data.isNotEmpty) {
                                  return GridView.builder(
                                    padding: const EdgeInsets.only(top: 10.0),
                                    itemCount: data.length,
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisSpacing: 15.0,
                                          crossAxisCount: 3,
                                          mainAxisExtent: height * 0.15,
                                        ),
                                    itemBuilder: (context, index) {
                                      var meetingData = data[index];
                                      return GestureDetector(
                                        onTap: () async {
                                          if (await UserPreferences.checkPaidStatus()) {
                                            DialogBox.showPremiumDialog(
                                              context,
                                            );
                                          } else {
                                            if (meetingData.moduleName
                                                .toLowerCase()
                                                .contains('support')) {
                                              context.push('/support');
                                            } else {
                                              moduleNavigate(
                                                context: context,
                                                type: meetingData.moduleType,
                                                moduleName:
                                                    meetingData.moduleName,
                                                page: 'bottomNavigate',
                                              );
                                            }
                                          }
                                        },
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,

                                          children: [
                                            Container(
                                              height: height * 0.08,
                                              width: width * 0.3,
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  colors: [
                                                    Themes.containerTopColor,
                                                    Themes.containerTopColor,
                                                    Themes.containerEndColor,
                                                  ],
                                                  begin: Alignment.topCenter,
                                                  end: Alignment.bottomCenter,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                                boxShadow: [
                                                  // Top shadow (Original: Colors.black.withValues(alpha: 0.7))
                                                  BoxShadow(
                                                    color: Colors.black.withValues(
                                                      alpha:
                                                          0.6, // Alpha value for 70% opacity
                                                    ),
                                                    blurRadius: 3,
                                                    offset: Offset(
                                                      0,
                                                      -4,
                                                    ), // negative Y offset = shadow on top
                                                  ),
                                                  // Right shadow (Original: Colors.black.withValues(alpha: 0.7))
                                                  BoxShadow(
                                                    color: Colors.black.withValues(
                                                      alpha:
                                                          0.6, // Alpha value for 70% opacity
                                                    ),
                                                    blurRadius: 3,
                                                    offset: Offset(
                                                      4,
                                                      0,
                                                    ), // positive X offset = shadow on right
                                                  ),
                                                ],
                                              ),
                                              child: Center(
                                                child: SizedBox(
                                                  height:
                                                      height *
                                                      0.05, // icon size
                                                  width:
                                                      width * 0.1, // icon size
                                                  child: SvgPicture.network(
                                                    '${ApiEndPoints.baseUrl}/${meetingData.moduleIcon}',
                                                    fit: BoxFit.cover,
                                                    colorFilter:
                                                        const ColorFilter.mode(
                                                          Colors.white,
                                                          BlendMode.srcIn,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: height * 0.004,
                                              ),
                                              child: Text(
                                                meetingData.moduleName,
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                }
                                return SizedBox.shrink();
                              },
                            ),

                            Selector<
                              ModuleListController,
                              List<ComplementaryListModel>
                            >(
                              selector:
                                  (BuildContext, value) => value.complementary,
                              builder: (
                                BuildContext context,
                                data,
                                Widget? child,
                              ) {
                                if (data.isNotEmpty) {
                                  return Column(
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.only(
                                          top: height * 0.01,
                                        ),
                                        child: Divider(
                                          height: 0.3,
                                          color: Colors.black38,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: 15.0,
                                        ),
                                        child: GridView.builder(
                                          padding: const EdgeInsets.only(
                                            top: 10.0,
                                          ),
                                          itemCount: data.length,
                                          shrinkWrap: true,
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          gridDelegate:
                                              SliverGridDelegateWithFixedCrossAxisCount(
                                                crossAxisSpacing: 15.0,
                                                crossAxisCount: 3,
                                                mainAxisExtent: height * 0.15,
                                              ),
                                          itemBuilder: (context, index) {
                                            var complementaryData = data[index];
                                            return GestureDetector(
                                              onTap: () {
                                                moduleNavigate(
                                                  context: context,
                                                  type:
                                                      complementaryData
                                                          .moduleType,
                                                  moduleName:
                                                      complementaryData
                                                          .moduleName,
                                                  page: 'bottomNavigate',
                                                  complementary:
                                                      'complementary',
                                                );
                                              },
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Container(
                                                    height: height * 0.08,
                                                    width: width * 0.3,
                                                    decoration: BoxDecoration(
                                                      gradient: LinearGradient(
                                                        colors: [
                                                          Themes
                                                              .containerTopColor,
                                                          Themes
                                                              .containerTopColor,
                                                          Themes
                                                              .containerEndColor,
                                                        ],
                                                        begin:
                                                            Alignment.topCenter,
                                                        end:
                                                            Alignment
                                                                .bottomCenter,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10.0,
                                                          ),
                                                      boxShadow: [
                                                        // Top shadow (Original: Colors.black.withValues(alpha: 0.7))
                                                        BoxShadow(
                                                          color: Colors.black
                                                              .withValues(
                                                                alpha:
                                                                    0.8, // Alpha value for 70% opacity
                                                              ),
                                                          blurRadius: 6,
                                                          offset: Offset(
                                                            0,
                                                            -4,
                                                          ), // negative Y offset = shadow on top
                                                        ),
                                                        // Right shadow (Original: Colors.black.withValues(alpha: 0.7))
                                                        BoxShadow(
                                                          color: Colors.black
                                                              .withValues(
                                                                alpha:
                                                                    0.8, // Alpha value for 70% opacity
                                                              ),
                                                          blurRadius: 6,
                                                          offset: Offset(
                                                            4,
                                                            0,
                                                          ), // positive X offset = shadow on right
                                                        ),
                                                      ],
                                                    ),
                                                    child: Center(
                                                      child: SizedBox(
                                                        height:
                                                            height *
                                                            0.05, // icon size
                                                        width:
                                                            width *
                                                            0.1, // icon size
                                                        child: SvgPicture.network(
                                                          '${ApiEndPoints.baseUrl}/${complementaryData.moduleIcon}',
                                                          fit: BoxFit.contain,
                                                          colorFilter:
                                                              const ColorFilter.mode(
                                                                Colors.white,
                                                                BlendMode.srcIn,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.only(
                                                      top: height * 0.004,
                                                    ),
                                                    child: Text(
                                                      complementaryData
                                                          .moduleName,
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  );
                                }
                                return SizedBox.shrink();
                              },
                            ),
                          ],
                        ),
                      ),
                    ))
                : NetworkError();
          },
        ),
      ),
    );
  }
}
