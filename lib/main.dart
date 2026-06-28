import 'package:flutter/cupertino.dart';
import 'package:my_task_manager/app.dart';
import 'package:my_task_manager/ui/controllers/auth_controller.dart';


Future<void> main() async {

   WidgetsFlutterBinding.ensureInitialized();

  await AuthController.getUserData();

  runApp(TaskManagerApp());
}
