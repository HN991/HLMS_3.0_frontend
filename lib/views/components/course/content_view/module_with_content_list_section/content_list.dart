import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppResponsive,
        Content,
        ContentListProvider,
        ContentModuleProgress,
        ContentTimeLineTile,
        CourseModuleName,
        AppColors,
        Module;

class ContentList extends StatelessWidget {
  const ContentList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final contentListProvider = Provider.of<ContentListProvider>(context);
    return Container(
      // margin:
      //     Responsive.isDesktop(context) ? null : const EdgeInsets.only(top: 0),
      padding:
          AppResponsive.isDesktop(context) ? const EdgeInsets.all(16) : null,
      decoration: BoxDecoration(
        border: Border.all(
          width: 2,
          color: AppColors.white,
        ),
        borderRadius:
            AppResponsive.isDesktop(context) ? BorderRadius.circular(20) : null,
        color: AppColors.white,
        // color: AppColors.red,
      ),
      height: AppResponsive.isDesktop(context) ? 1000 : 400,
      width: 500,
      child: SizedBox(
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: contentListProvider.modules.length,
          itemBuilder: (context, moduleIndex) {
            Module module = contentListProvider.modules[moduleIndex];

            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.grey.withAlpha(200)),
              ),
              // padding: const EdgeInsets.all(4),
              margin: AppResponsive.isDesktop(context)
                  ? const EdgeInsets.symmetric(vertical: 5)
                  : const EdgeInsets.symmetric(vertical: 3),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: ExpansionPanelList(
                  elevation: 1,
                  expandedHeaderPadding: const EdgeInsets.all(0),
                  expansionCallback: (int index, bool isExpanded) {
                    // Handle expansion
                    contentListProvider.toggleExpansion(moduleIndex);
                  },
                  children: [
                    ExpansionPanel(
                      headerBuilder: (BuildContext context, bool isExpanded) {
                        return Padding(
                          padding: AppResponsive.isDesktop(context)
                              ? const EdgeInsets.all(8)
                              : const EdgeInsets.all(0),
                          child: SizedBox(
                            height: 76,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: AppResponsive.isDesktop(context)
                                      ? const EdgeInsets.all(8.0)
                                      : const EdgeInsets.only(left: 10),
                                  child: ContentModuleProgress(
                                    totalCompleted:
                                        module.getPassCount().toDouble(),
                                    totalContent:
                                        module.getContentLength().toDouble(),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Padding(
                                  padding: const EdgeInsets.only(top: 14),
                                  child: SizedBox(
                                    height: 70,
                                    width: AppResponsive.isDesktop(context)
                                        ? 310
                                        : 150,
                                    child: CourseModuleName(
                                      moduleId: module.id,
                                      moduleName: module.name,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      body: Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: Column(
                          children: module.content.map((Content content) {
                            return ContentTimeLineTile(
                              isFirst: content.isFirst,
                              isLast: content.isLast,
                              isPass: content.isPass,
                              isCurrent: content.isCurrent,
                              name: content.name,
                            );
                          }).toList(),
                        ),
                      ),
                      isExpanded: module.isExpanded,
                      canTapOnHeader:
                          true, // Allow tapping on the header to expand/collapse
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
