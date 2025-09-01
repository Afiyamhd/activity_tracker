import 'package:activity_tracker/widgets/button_widget.dart';
import 'package:activity_tracker/widgets/textfield.dart';
import 'package:flutter/material.dart';

class CreateTaskScreen extends StatefulWidget {
  const CreateTaskScreen({Key? key}) : super(key: key);

  @override
  _CreateTaskScreenState createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends State<CreateTaskScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _tagController = TextEditingController();

  DateTime selectedDate = DateTime.now();
  TimeOfDay startTime = TimeOfDay(hour: 12, minute: 0);
  TimeOfDay endTime = TimeOfDay(hour: 11, minute: 59);
  String taskType = 'Personal';
  List<String> tags = ['Office', 'Home', 'Urgent', 'Work'];
  final Map<String, Color> tagColors = {
    'Office': Colors.purple,
    'Home': Colors.orange,
    'Urgent': Colors.red,
    'Work': Colors.blue,
  };

  void _pickDate() async {
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (date != null) setState(() => selectedDate = date);
  }

  void _pickTime(bool isStart) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: isStart ? startTime : endTime,
    );
    if (picked != null) {
      setState(() {
        if (isStart)
          startTime = picked;
        else
          endTime = picked;
      });
    }
  }

  void _addTagDialog() {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text("New Tag"),
            content: TextField(
              controller: _tagController,
              decoration: const InputDecoration(hintText: "Enter tag name"),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel"),
              ),
              TextButton(
                onPressed: () {
                  if (_tagController.text.isNotEmpty) {
                    setState(() => tags.add(_tagController.text));
                  }
                  _tagController.clear();
                  Navigator.pop(context);
                },
                child: const Text("Save"),
              ),
            ],
          ),
    );
  }

  String _monthName(int month) {
    const months = [
      '',
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return months[month];
  }

  @override
  Widget build(BuildContext context) {
    final labelStyle = TextStyle(color: Colors.grey[700]);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Task", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
            Text("Title", style: labelStyle),
            TextField(controller: _titleController),
            const SizedBox(height: 16),

            Text("Date", style: labelStyle),
            ListTile(
              title: Text(
                "${selectedDate.day} ${_monthName(selectedDate.month)} ${selectedDate.year}",
              ),
              trailing: const Icon(Icons.calendar_today),
              onTap: _pickDate,
            ),
            const SizedBox(height: 16),

            Text("Time", style: labelStyle),
            Row(
              children: [
                Expanded(
                  child: ListTile(
                    title: Text(startTime.format(context)),
                    onTap: () => _pickTime(true),
                  ),
                ),
                Expanded(
                  child: ListTile(
                    title: Text(endTime.format(context)),
                    onTap: () => _pickTime(false),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Text("Description", style: labelStyle),
            AppTextfield(controller: _descController, hintText: '',),
            const SizedBox(height: 16),

            Text("Type", style: labelStyle),
            Row(
              children:
                  ['Personal', 'Private', 'Secret'].map((type) {
                    return Expanded(
                      child: RadioListTile<String>(
                        title: Text(type),
                        value: type,
                        groupValue: taskType,
                        onChanged: (value) => setState(() => taskType = value!),
                      ),
                    );
                  }).toList(),
            ),
            const SizedBox(height: 16),

            Text("Tags", style: labelStyle),
            Wrap(
              spacing: 10,
              children: tags.map((tag) => Chip(label: Text(tag))).toList(),
            ),
            TextButton(
              onPressed: _addTagDialog,
              child: const Text(
                "+ Add new tag",
                style: TextStyle(color: Colors.indigo),
              ),
            ),
            const SizedBox(height: 24),
            ButtonWidget(
                buttonTitle: "Create",
                onPressed: () {
                 
                },
              ),
          ],
        ),
      ),
    );
  }
}
