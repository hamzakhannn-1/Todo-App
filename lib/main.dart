import 'package:material_ui/material_ui.dart';
import 'package:practice_flutter/App%20Asset/Add%20Task%20UI/add_task_ui.dart';
import 'package:practice_flutter/App%20Asset/Widgets/tasks_widget.dart';
import 'package:practice_flutter/App%20Asset/app_colors.dart';
import 'package:practice_flutter/App%20Asset/Widgets/categories_widget.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen());
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff9faff),
      appBar: AppBar(
        backgroundColor: Color(0xfff9faff),
        leading: IconButton(
          onPressed: () {},
          icon: Icon(
            Icons.drag_handle,
            size: 24,
            color: AppColors.onSurfaceColor,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.search,
                size: 24,
                color: AppColors.onSurfaceColor,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.notifications_none,
                size: 24,
                color: AppColors.onSurfaceColor,
              ),
            ),
          ),
        ],
      ),floatingActionButton: OutlinedButton(                       
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => AddTasks()),
                    );
                    setState(() {});
                  },
                  style:OutlinedButton.styleFrom(
                    backgroundColor: AppColors.iconsDecorationColor,
                    shadowColor: AppColors.iconsDecorationColor.withValues(
                      alpha: 0.6,
                    ),
                    elevation: 8,
                    shape: CircleBorder(),
                    padding: .all(23),
                  ),
                  child: Icon(Icons.add, color: Colors.white, size: 30),
                ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "What's Up, Joy!",
              style: TextStyle(
                color: AppColors.textColor,
                fontSize: 35,
                fontWeight: .bold,
              ),
            ),
            SizedBox(height: 15),
            Text(
              "CATEGORIES",
              style: TextStyle(
                color: AppColors.onSurfaceColor,
                fontSize: 15,
                fontWeight: .w600,
              ),
            ),
            SizedBox(height: 15),
            SizedBox(
              height: 95,
              child: CategoriesWidget()),
            SizedBox(height: 25),
            Text(
              "TODAY'S TASKS",
              style: TextStyle(
                color: AppColors.onSurfaceColor,
                fontSize: 15,
                fontWeight: .w600,
              ),
            ),
            SizedBox(height: 15),
                Expanded(child: TasksWidget()),
          ],
        ),
      ),
    );
  }
}
