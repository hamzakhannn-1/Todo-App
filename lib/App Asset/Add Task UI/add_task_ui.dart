import 'package:material_ui/material_ui.dart';
import 'package:practice_flutter/App%20Asset/app_colors.dart';
import 'package:practice_flutter/Logic%20Classes/text_control.dart';
import 'package:practice_flutter/main.dart';

class AddTasks extends StatefulWidget {
  const AddTasks({super.key});

  @override
  State<AddTasks> createState() => _AddTasksState();
}

class _AddTasksState extends State<AddTasks> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff9faff),
      body: Padding(
        padding: const EdgeInsets.only(
          left: 35,
          right: 35,
          top: 45,
          bottom: 45,
        ),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                  );
                  setState(() {});
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: AppColors.borderColor, width: 3),
                  shape: CircleBorder(),
                  padding: EdgeInsets.all(20),
                ),
                child: Icon(Icons.close, size: 22, color: Colors.black),
              ),
            ),
            SizedBox(height: 140),
            TextField(
              controller: TextControl.textControl,
              decoration: InputDecoration(
                hintText: "Enter new task",
                hintStyle: TextStyle(
                  color: AppColors.onSurfaceColor,
                  fontSize: 25,
                  fontWeight: .w500,
                ),
                border: InputBorder.none,
              ),
              style: TextStyle(
                color: AppColors.textColor,
                fontSize: 25,
                fontWeight: .w500,
              ),
              maxLines: 2,
            ),
            Align(
              alignment: Alignment.topLeft,
              child: Row(
                spacing: 8,
                children: [
                  OutlinedButton(
                    onPressed: () {},

                    style: OutlinedButton.styleFrom(
                      backgroundColor: Color(0xfff9faff),
                      side: BorderSide(color: AppColors.borderColor, width: 3),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 15, bottom: 15),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 8,
                        children: [
                          Icon(
                            Icons.calendar_today_outlined,
                            size: 20,
                            color: AppColors.onSurfaceColor,
                          ),
                          Text(
                            "Today",
                            style: TextStyle(
                              color: AppColors.onSurfaceColor,
                              fontSize: 16,
                              fontWeight: .w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Color(0xfff9faff),
                      side: BorderSide(color: AppColors.borderColor, width: 3),
                      shape: CircleBorder(),
                      padding: EdgeInsets.all(8),
                      fixedSize: Size(54, 54),
                    ),
                    child: Icon(
                      Icons.radio_button_checked,
                      color: AppColors.iconsDecorationColor,
                      size: 32,
                      shadows: [
                        Shadow(
                          color: AppColors.iconsDecorationColor.withValues(
                            alpha: 0.6,
                          ),
                          blurRadius: 2,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 70),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 20,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.create_new_folder_outlined,
                    size: 28,
                    color: AppColors.onSurfaceColor,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.flag_outlined,
                    size: 28,
                    color: AppColors.onSurfaceColor,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.bedtime_outlined,
                    size: 25,
                    color: AppColors.onSurfaceColor,
                  ),
                ),
              ],
            ),
            Spacer(),
            Align(
              alignment: Alignment.bottomRight,
              child: OutlinedButton(
                onPressed: () {
                  TextControl.toDoList.add(TextControl.textControl.text);
                  TextControl.isCompletedList.add(false);
                  TextControl.textControl.clear();
                  setState(() {});
                },
                style: OutlinedButton.styleFrom(
                  backgroundColor: AppColors.iconsDecorationColor,
                  shadowColor: AppColors.iconsDecorationColor.withValues(
                    alpha: 0.6,
                  ),
                  elevation: 8,
                ),
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: 15,
                    bottom: 15,
                    left: 4,
                    right: 4,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "New task",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: .w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
