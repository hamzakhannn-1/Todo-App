import 'package:material_ui/material_ui.dart';
import 'package:practice_flutter/App%20Asset/app_colors.dart';

class CategoriesWidget extends StatelessWidget {
  const CategoriesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: 1,
      itemBuilder:(context,index){
      return Row(
        spacing: 5,
        children: [
          Container(
            height: 95,
            width: 190,
            decoration: BoxDecoration(
              color: AppColors.widgetColor,
              borderRadius: .circular(14),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "40 tasks",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: AppColors.onSurfaceColor, fontSize: 15),
                  ),
                  SizedBox(height: 2),
                  Text(
                    "Business",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColors.textColor,
                      fontSize: 20,
                      fontWeight: .w800,
                    ),
                  ),
                  SizedBox(height: 8),
                  Stack(
                    alignment: Alignment.bottomLeft,
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        height: 4,
                        width: 180,
                        decoration: BoxDecoration(
                          color: AppColors.taskIndicatorColor,
                          borderRadius: .circular(8),
                        ),
                      ),
                      FractionallySizedBox(
                        widthFactor: 0.5,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Container(
                                height: 4,
                                decoration: BoxDecoration(
                                  color: AppColors.iconsDecorationColor,
                                  borderRadius: .horizontal(left: .circular(8)),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.iconsDecorationColor.withValues(alpha: 0.6),
                                      blurRadius: 6,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              height: 7,
                              width: 3,
                              decoration: BoxDecoration(
                                color: AppColors.iconsDecorationColor,
                                borderRadius: .circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.iconsDecorationColor.withValues(alpha: 0.6),
                                    blurRadius: 6,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Container(
            height: 95,
            width: 190,
            decoration: BoxDecoration(
              color: AppColors.widgetColor,
              borderRadius: .circular(14),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "25 tasks",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: AppColors.onSurfaceColor, fontSize: 15),
                  ),
                  SizedBox(height: 2),
                  Text(
                    "Personal",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColors.textColor,
                      fontSize: 20,
                      fontWeight: .w800,
                    ),
                  ),
                  SizedBox(height: 8),
                  Stack(
                    alignment: Alignment.bottomLeft,
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        height: 4,
                        width: 180,
                        decoration: BoxDecoration(
                          color: AppColors.taskIndicatorColor,
                          borderRadius: .circular(8),
                        ),
                      ),
                      FractionallySizedBox(
                        widthFactor: 0.2,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Container(
                                height: 4,
                                decoration: BoxDecoration(
                                  color: AppColors.iconsDecorationColor,
                                  borderRadius: .horizontal(left: .circular(8)),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.iconsDecorationColor.withValues(alpha: 0.6),
                                      blurRadius: 6,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              height: 7,
                              width: 3,
                              decoration: BoxDecoration(
                                color: AppColors.iconsDecorationColor,
                                borderRadius: .circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.iconsDecorationColor.withValues(alpha: 0.6),
                                    blurRadius: 6,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      );
      },
    );
  }
}
