import 'package:edsurance_app/shared_preference/shared_preference.dart';
import 'package:edsurance_app/theme_colors/colors.dart';

import 'package:edsurance_app/widgets/network_lottie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'config/api_endpoints.dart';
import 'controller/alert_controller.dart';
import 'core/utils/dialog.dart';
import 'model_class/module_list_model.dart';

class AlertView extends StatefulWidget {
  const AlertView({super.key});

  @override
  State<AlertView> createState() => _AlertViewState();
}

class _AlertViewState extends State<AlertView> {
  late AlertController _alertController;
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _alertController.initConnectivity();
    });

    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _alertController = context.read<AlertController>();
  }

  @override
  void dispose() {
    _alertController.connectionCancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: const Text("Alerts"),
        ),
        body: Selector<
          AlertController,
          ({
            List<ModuleListModel> alertModules,
            bool isConnected,
            bool isLoading,
          })
        >(
          selector:
              (BuildContext, value) => (
                alertModules: value.alertModules,
                isConnected: value.isConnected,
                isLoading: value.isLoading,
              ),
          builder: (BuildContext context, data, Widget? child) {
            return data.isConnected
                ? (data.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : data.alertModules.isNotEmpty
                    ? Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: GridView.builder(
                        itemCount: data.alertModules.length,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisSpacing: 15.0,
                          crossAxisCount: 3,
                          mainAxisExtent: height * 0.15,
                        ),
                        itemBuilder: (context, index) {
                          var alertModulesData = data.alertModules[index];
                          return GestureDetector(
                            onTap: () async {
                              if (await UserPreferences.checkPaidStatus()) {
                                DialogBox.showPremiumDialog(context);
                              } else {
                                context.push(
                                  '/jobOpportunity/${alertModulesData.moduleName}/${alertModulesData.moduleType}/bottomNavigate',
                                );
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
                                        '${ApiEndPoints.baseUrl}/${alertModulesData.moduleIcon}',
                                        fit: BoxFit.cover,
                                        colorFilter: const ColorFilter.mode(
                                          Colors.white,
                                          BlendMode.srcIn,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding:  EdgeInsets.only(top: height * 0.004),
                                  child: Text(
                                    alertModulesData.moduleName,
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
                      ),
                    )
                    : Center(child: const Text('No Alerts available...')))
                : NetworkError();
          },
        ),
      ),
    );
  }
}
