import 'package:flutter/material.dart';
import 'task_1/task_1.dart';
import 'task_2/task_2.dart';
import 'task_3/task_3.dart';
import 'task_4/task_4.dart';
import 'task_5/task_5.dart';
import 'task_6/task_6.dart';
import 'task_7/task_7.dart';
import 'task_8/task_8.dart';
import 'task_9/task_9.dart';
import 'task_10/task_10.dart';
import 'task_11/task_11.dart';
import 'task_12/task_12.dart';
import 'task_13/task_13.dart';
import 'task_14/task_14.dart';
import 'task_15/task_15.dart';
import 'task_16/task_16.dart';
import 'task_17/task_17.dart';
import 'task_18/task_18.dart';
import 'task_19/task_19.dart';
import 'task_20/task_20.dart';
import 'task_21/task_21.dart';
import 'task_22/task_22.dart';
import 'task_23/task_23.dart';
import 'task_24/task_24.dart';
import 'task_25/task_25.dart';
import 'task_26/task_26.dart';
import 'task_27/task_27.dart';
import 'task_28/task_28.dart';
import 'task_29/task_29.dart';
import 'task_30/task_30.dart';
import 'task_31/task_31.dart';
import 'task_32/task_32.dart';
import 'task_33/task_33.dart';
import 'task_34/task_34.dart';
import 'task_35/task_35.dart';
import 'task_36/task_36.dart';
import 'task_37/task_37.dart';
import 'task_38/task_38.dart';
import 'task_39/task_39.dart';
import 'task_40/task_40.dart';
import 'task_41/task_41.dart';
import 'task_42/task_42.dart';
import 'task_43/task_43.dart';
import 'task_44/task_44.dart';
import 'final_tasks/profile_screen.dart';
import 'final_tasks/product_catalog.dart';
import 'final_tasks/custom_button_task.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Assignment Module 3',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: MainMenu(),
    );
  }
}

class MainMenu extends StatelessWidget {
  MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> tasks = [
      {'title': 'Task 1: Hello World', 'widget': Task1()},
      {'title': 'Task 2: Counter App', 'widget': Task2()},
      {'title': 'Task 3: Text Styling', 'widget': Task3()},
      {'title': 'Task 4: Login Screen', 'widget': Task4()},
      {'title': 'Task 5: Row Layout', 'widget': Task5()},
      {'title': 'Task 6: Profile Card', 'widget': Task6()},
      {'title': 'Task 7: Image Grid', 'widget': Task7()},
      {'title': 'Task 8: Simple List', 'widget': Task8()},
      {'title': 'Task 9: Calculator UI', 'widget': Task9()},
      {'title': 'Task 10: Shopping Cart', 'widget': Task10()},
      {'title': 'Task 11: Counter +/-', 'widget': Task11()},
      {'title': 'Task 12: Toggle Background', 'widget': Task12()},
      {'title': 'Task 13: Change Image', 'widget': Task13()},
      {'title': 'Task 14: Photo Gallery', 'widget': Task14()},
      {'title': 'Task 15: Asset Images', 'widget': Task15()},
      {'title': 'Task 16: Image Carousel', 'widget': Task16()},
      {'title': 'Task 17: Registration Form', 'widget': Task17()},
      {'title': 'Task 18: Feedback Form', 'widget': Task18()},
      {'title': 'Task 19: Search Bar', 'widget': Task19()},
      {'title': 'Task 20: Task Manager', 'widget': Task20()},
      {'title': 'Task 21: Simple Nav', 'widget': Task21()},
      {'title': 'Task 22: Named Routes', 'widget': Task22()},
      {'title': 'Task 23: Drawer Nav', 'widget': Task23()},
      {'title': 'Task 24: Bottom Nav', 'widget': Task24()},
      {'title': 'Task 25: Swipe to Dismiss', 'widget': Task25()},
      {'title': 'Task 26: Infinite Scroll', 'widget': Task26()},
      {'title': 'Task 27: Custom List', 'widget': Task27()},
      {'title': 'Task 28: Horizontal List', 'widget': Task28()},
      {'title': 'Task 29: Stack Overlay', 'widget': Task29()},
      {'title': 'Task 30: Positioned Profile', 'widget': Task30()},
      {'title': 'Task 31: Stack Card FAB', 'widget': Task31()},
      {'title': 'Task 32: Stack Button', 'widget': Task32()},
      {'title': 'Task 33: FadeIn Image', 'widget': Task33()},
      {'title': 'Task 34: Animated Box', 'widget': Task34()},
      {'title': 'Task 35: Pulsing Button', 'widget': Task35()},
      {'title': 'Task 36: Slide Transition', 'widget': Task36()},
      {'title': 'Task 37: Provider Counter', 'widget': Task37()},
      {'title': 'Task 38: Provider Cart', 'widget': Task38()},
      {'title': 'Task 39: Provider Theme', 'widget': Task39()},
      {'title': 'Task 40: Provider Auth', 'widget': Task40()},
      {'title': 'Task 41: Rating Widget', 'widget': Task41()},
      {'title': 'Task 42: Progress Bar', 'widget': Task42()},
      {'title': 'Task 43: Custom Card', 'widget': Task43()},
      {'title': 'Task 44: Avatar Badge', 'widget': Task44()},
      {'title': 'Final: Profile Screen', 'widget': FinalProfileScreen()},
      {'title': 'Final: Product Catalog', 'widget': FinalProductCatalog()},
      {'title': 'Final: Custom Button', 'widget': FinalCustomButtonTask()},
      
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Assignment Tasks'),
      ),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(tasks[index]['title']),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => tasks[index]['widget']),
              );
            },
          );
        },
      ),
    );
  }
}
