import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controller/module_controller.dart';
import '../theme_colors/colors.dart';

class SearchFieldCustom extends StatefulWidget {
  final ValueChanged<String>? onChanged;
  final TextEditingController searchController;
  final IconData? icon;
  SearchFieldCustom({
    super.key,
    required this.onChanged,
    required this.searchController,
    this.icon,
  });

  @override
  State<SearchFieldCustom> createState() => _SearchFieldCustomState();
}

class _SearchFieldCustomState extends State<SearchFieldCustom> {
  final GlobalKey _textFieldKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    //final width = MediaQuery.of(context).size.width;
    return TextField(
      key: _textFieldKey,
      controller: widget.searchController,
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        hintText: "Search modules..",
        hintStyle: TextStyle(color: Themes.borderColor),
        prefixIcon: const Icon(Icons.search),
        suffixIcon:
            widget.icon != null
                ? GestureDetector(
                  onTap: () async {
                    final RenderBox box =
                        _textFieldKey.currentContext!.findRenderObject()
                            as RenderBox;
                    final Offset offset = box.localToGlobal(Offset.zero);
                    final Size size = box.size;

                    final data = await showMenu<String>(
                      context: context,
                      color: Colors.white,
                      position: RelativeRect.fromLTRB(
                        offset.dx + size.width, // Start from right edge
                        offset.dy, // Align top with text field
                        0, // Unused
                        0, // Unused
                      ),
                      items: [
                        PopupMenuItem<String>(
                          value: 'Video',
                          height: height * 0.04,
                          child: Row(
                            children: [
                              Icon(Icons.video_library_sharp),
                              SizedBox(width: 8),
                              Text(
                                'Video',
                                style: TextStyle(fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                        PopupMenuItem<String>(
                          value: 'Audio',
                          height: height * 0.04,
                          child: Row(
                            children: [
                              Icon(Icons.multitrack_audio_outlined),
                              SizedBox(width: 8),
                              Text(
                                'Audio',
                                style: TextStyle(fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                        PopupMenuItem<String>(
                          value: 'PDF',
                          height: height * 0.04,
                          child: Row(
                            children: [
                              Icon(Icons.picture_as_pdf),
                              SizedBox(width: 8),
                              Text(
                                'PDF',
                                style: TextStyle(fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                        PopupMenuItem<String>(
                          value: 'Poster',
                          height: height * 0.04,
                          child: Row(
                            children: [
                              Icon(Icons.image),
                              SizedBox(width: 8),
                              Text(
                                'Poster',
                                style: TextStyle(fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                        PopupMenuItem<String>(
                          value: 'Alerts',
                          height: height * 0.04,
                          child: Row(
                            children: [
                              Icon(Icons.notifications_active),
                              SizedBox(width: 8),
                              Text(
                                'Alerts',
                                style: TextStyle(fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                        PopupMenuItem<String>(
                          value: 'Live Interaction',
                          height: height * 0.04,
                          child: Row(
                            children: [
                              Icon(Icons.meeting_room_sharp),
                              SizedBox(width: 8),
                              Text(
                                'Live Interaction',
                                style: TextStyle(fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                        PopupMenuItem<String>(
                          value: 'Assessment',
                          height: height * 0.04,
                          child: Row(
                            children: [
                              Icon(Icons.assessment_outlined),
                              SizedBox(width: 8),
                              Text(
                                'Assessment',
                                style: TextStyle(fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );

                    context.read<ModuleListController>().fetchSearchModuleList(
                      data!,
                      'module',
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      vertical: 5.0,
                      horizontal: 8.0,
                    ),
                    width: 30,
                    decoration: BoxDecoration(
                      color: Themes.themeColor,
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: Icon(widget.icon, color: Colors.white),
                  ),
                )
                : null,
        filled: true,
        fillColor: Colors.white,
        hoverColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
