import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../config/api_endpoints.dart';
import '../../controller/assessment_controller.dart';
import '../../core/utils/dialog.dart';
import '../../model_class/module_list_model.dart';
import '../../shared_preference/shared_preference.dart';
import '../../theme_colors/colors.dart';

import '../../widgets/network_lottie.dart';

class AssessmentView extends StatefulWidget {
  const AssessmentView({super.key});

  @override
  State<AssessmentView> createState() => _AssessmentViewState();
}

class _AssessmentViewState extends State<AssessmentView> {
  late AssessmentController _assessmentController;
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _assessmentController.initConnectivity();
    });

    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _assessmentController = context.read<AssessmentController>();
  }

  @override
  void dispose() {
    _assessmentController.connectionCancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text("Assessment"),
      ),
      body: Selector<
        AssessmentController,
        ({
          List<ModuleListModel> assessmentList,
          bool isConnected,
          bool isLoading,
        })
      >(
        selector:
            (BuildContext, value) => (
              assessmentList: value.assessmentList,
              isConnected: value.isConnected,
              isLoading: value.isLoading,
            ),
        builder: (BuildContext context, data, Widget? child) {
          return data.isConnected
              ? (data.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : data.assessmentList.isNotEmpty
                  ? Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: GridView.builder(
                      itemCount: data.assessmentList.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisSpacing: 15.0,
                        crossAxisCount: 3,
                        mainAxisExtent: height * 0.15,
                      ),
                      itemBuilder: (context, index) {
                        var assessmentListData = data.assessmentList[index];
                        return GestureDetector(
                          onTap: () async {
                            if (await UserPreferences.checkPaidStatus()) {
                              DialogBox.showPremiumDialog(context);
                            } else {
                              context.push(
                                '/assessmentTopic/${assessmentListData.moduleName}/assessment',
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
                                  ],
                                ),
                                child: Center(
                                  child: SizedBox(
                                    height: height * 0.05, // icon size
                                    width: width * 0.1, // icon size
                                    child: SvgPicture.network(
                                      '${ApiEndPoints.baseUrl}/${assessmentListData.moduleIcon}',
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
                                padding: EdgeInsets.only(top: height * 0.004),
                                child: Text(
                                  assessmentListData.moduleName,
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
                  : const Center(child: Text('No Assessment available...')))
              : NetworkError();
        },
      ),
    );
  }
}
