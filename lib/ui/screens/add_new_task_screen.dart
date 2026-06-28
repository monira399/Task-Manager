import 'package:flutter/material.dart';
import 'package:my_task_manager/data/services/api_caller.dart';
import 'package:my_task_manager/data/utils/urls.dart';
import 'package:my_task_manager/ui/widgets/centered_progress_indicator.dart';
import 'package:my_task_manager/ui/widgets/snack_bar_massage.dart';
import 'package:my_task_manager/ui/widgets/tm_appbar.dart';
class AddNewTaskScreen extends StatefulWidget {
  const AddNewTaskScreen({super.key});

  @override
  State<AddNewTaskScreen> createState() => _AddNewTaskScreenState();
}

class _AddNewTaskScreenState extends State<AddNewTaskScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _addNewTaskscreenInProgress = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TMAppBar(fromUpdateProfile: null),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              children: [
                const SizedBox(height: 32,),
                Text('Add New Task', style: Theme.of(context).textTheme.titleLarge,),
                const SizedBox(height: 16,),
                TextFormField(
                  controller: _titleController,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    hintText: 'Title'
                  ),
                  validator: (String? value) {
                    if(value?.trim().isEmpty ?? true){
                      return 'Enter your title';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 8,),
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 6,
                  decoration: InputDecoration(
                      hintText: 'Description'
                  ),
                  validator: (String? value) {
                    if(value?.trim().isEmpty ?? true){
                      return 'Enter your description';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16,),
                Visibility(
                  visible: _addNewTaskscreenInProgress == false,
                  replacement: CenterProgressIndicator(),
                  child: FilledButton(
                    onPressed: _onTapAddButton , child: Text('Add')))

              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onTapAddButton() {
    if(_formKey.currentState!.validate()) {
      _addNewTask();

    }
  }

  Future<void> _addNewTask() async {
    setState(() {
      _addNewTaskscreenInProgress = true;
    });

    Map<String, dynamic> requestBody = {
     "title": _titleController.text.trim(),
    "slug": "xiaomi",
    "description": _descriptionController.text.trim(),
    };

    final ApiResponse response = await ApiCaller.postRequest(url:Urls.creatTaskUrl,
    body: requestBody);

    if (!mounted) {
      return;
    }

     setState(() {
      _addNewTaskscreenInProgress = false;
    });

    if(response.isSuccess) {
      _clearTextFields();
      showSnackBarMassage(context, 'New Task added');

    } else {
      showSnackBarMassage(context, response.errorMassage!);
    }
  }



  void _clearTextFields() {
    _titleController.clear();
    _descriptionController.clear();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}
