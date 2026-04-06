import 'package:edsurance_app/shared_preference/shared_preference.dart';
import 'package:edsurance_app/theme_colors/colors.dart';

import 'package:edsurance_app/widgets/search_field_custom.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'config/api_endpoints.dart';
import 'controller/module_controller.dart';
import 'core/utils/dialog.dart';
import 'core/utils/navigation_helper.dart';

class SeeAllView extends StatefulWidget {
  const SeeAllView({super.key});

  @override
  State<SeeAllView> createState() => _SeeAllViewState();
}

class _SeeAllViewState extends State<SeeAllView> {
  late TextEditingController searchController;
  @override
  void initState() {
    searchController = TextEditingController();
    context.read<ModuleListController>().fetchModuleList();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final moduleData = context.watch<ModuleListController>();
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.only(top: 10.0),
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
                            .fetchSearchModuleList(value, 'seeAll');
                      } else {
                        context.read<ModuleListController>().fetchModuleList();
                      }
                    },
                    searchController: searchController,
                  ),
                ),

                moduleData.seeAll.isNotEmpty
                    ? GridView.builder(
                      padding: const EdgeInsets.only(top: 15.0),
                      itemCount: moduleData.seeAll.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisSpacing: 15.0,
                        crossAxisCount: 3,
                        mainAxisExtent: height * 0.15,
                      ),
                      itemBuilder: (context, index) {
                        var data = moduleData.seeAll[index];
                        return GestureDetector(
                          onTap: () async {
                            if (await UserPreferences.checkPaidStatus()) {
                              DialogBox.showPremiumDialog(context);
                            } else {
                              if (data.moduleName.toLowerCase().contains(
                                'support',
                              )) {
                                context.push('/support');
                              } else {
                                moduleNavigate(
                                  context: context,
                                  type: data.moduleType,
                                  moduleName: data.moduleName,
                                  page: 'seeAll',
                                );
                              }
                            }
                          },
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.center,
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
                                  borderRadius: BorderRadius.circular(10.0),
                                    boxShadow: [
                                      // Top shadow (Original: Colors.black.withValues(alpha: 0.7))
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: 0.6, // Alpha value for 70% opacity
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
                                          alpha: 0.6, // Alpha value for 70% opacity
                                        ),
                                        blurRadius: 3,
                                        offset: Offset(
                                          4,
                                          0,
                                        ), // positive X offset = shadow on right
                                      ),
                                    ]

                                ),
                                child: Center(
                                  child: SizedBox(
                                    height: height * 0.05, // icon size
                                    width: width * 0.1, // icon size
                                    child: SvgPicture.network(
                                      '${ApiEndPoints.baseUrl}/${data.moduleIcon}',
                                      fit: BoxFit.contain,
                                      colorFilter: const ColorFilter.mode(
                                        Colors.white,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(top: height * 0.004),
                                child: Text(
                                  data.moduleName,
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
                    )
                    : moduleData.noSeeAll
                    ? moduleData.noAll
                        ? Padding(
                          padding: EdgeInsets.only(top: height * 0.4),
                          child: Align(
                            alignment: Alignment.center,
                            child: const Text('No Modules available...'),
                          ),
                        )
                        : Padding(
                          padding: EdgeInsets.only(
                            top: height * 0.4,
                            left: width * 0.4,
                          ),
                          child: CircularProgressIndicator(),
                        )
                    : Padding(
                      padding: EdgeInsets.only(top: height * 0.4),
                      child: Align(
                        alignment: Alignment.center,
                        child: const Text('No Results found...'),
                      ),
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
