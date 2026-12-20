import 'package:material_ui/material_ui.dart';
import 'package:practice_flutter/App%20Asset/app_colors.dart';
import 'package:practice_flutter/Logic%20Classes/text_control.dart';

class TasksWidget extends StatefulWidget {
  const new({super.key});

  @override
  State<TasksWidget> createState() => _TasksWidgetState();
}

class _TasksWidgetState extends State<TasksWidget> {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: TextControl.toDoList.length,
      separatorBuilder: (context, index) => SizedBox(height: 5),
      itemBuilder: (context, index) {
        bool currentStatus = TextControl.isCompletedList[index];
        return Container(
          height: 60,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.widgetColor,
            borderRadius: .circular(14),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 12, right: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 15,
              children: [
                GestureDetector(
                  onTap: () {
                    TextControl.isCompletedList[index] = !currentStatus;
                    setState(() {});
                  },
                  child: Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      color: currentStatus
                          ? AppColors.iconsDecorationColor
                          : AppColors.widgetColor,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.iconsDecorationColor,
                        width: 3,
                      ),
                    ),
                    child: currentStatus
                        ? Icon(Icons.check, size: 20, color: Colors.white)
                        : null,
                  ),
                ),
                Expanded(
                  child: Text(
                    TextControl.toDoList[index],
                    style: TextStyle(
                      decoration: currentStatus
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                      color: AppColors.textColor,
                      fontSize: 18,
                      fontWeight: .w500,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                Align(
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          setState(() {
                            TextEditingController editController = TextEditingController(
                              text: TextControl.toDoList[index]
                            );
                            showDialog(context: context, builder: (context){
                            return AlertDialog(
                            title: Text("Edit Text"),
                            content: TextField(
                              controller: editController,
                              autofocus: true,
                              decoration: InputDecoration(
                                hintText: "Edit your task",
                              ),
                            ),
                            actions: [
                              TextButton(onPressed: (){
                                Navigator.pop(context);
                              },
                              child: Text("Cancel",style: TextStyle(color: AppColors.textColor),)),
                              ElevatedButton(onPressed: (){
                                if(editController.text.isNotEmpty){
                                  TextControl.toDoList[index]=editController.text;
                                }
                                Navigator.pop(context);
                              },
                               child: Text("Save",style: TextStyle(color: AppColors.textColor),)
                               ),
                            ],
                            );
                          });
                          });
                        },
                        icon: Icon(Icons.edit, color: AppColors.onSurfaceColor),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() {});
                          TextControl.toDoList.removeAt(index);
                          TextControl.isCompletedList.removeAt(index);
                        },
                        icon: Icon(
                          Icons.delete,
                          color: AppColors.onSurfaceColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
