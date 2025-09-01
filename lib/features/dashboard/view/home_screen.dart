import 'package:activity_tracker/constants/appcolor.dart';
import 'package:activity_tracker/features/dashboard/model/category_model.dart';
import 'package:activity_tracker/features/dashboard/view/category_card.dart';
import 'package:activity_tracker/features/dashboard/view/userinfo_card.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<CategoryModel> taskCategories = [
    CategoryModel(
      icon: Image.asset("images/iMac 1.png"),
      title: "Completed",
      count: 10,
      color: Appcolors.completed,
    ),
    CategoryModel(
      icon: Image.asset("images/Time Square.png"),
      title: "Pending",
      count: 20,
      color: Appcolors.pending,
    ),
    CategoryModel(
      icon: Image.asset("images/Close Square.png"),
      title: "Cancelled",
      count: 10,
      color: Appcolors.cancelled,
    ),
    CategoryModel(
      icon: Image.asset("images/Folder 1.png"),
      title: "On Going",
      count: 10,
      color: Appcolors.onGoing,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Scaffold(
        backgroundColor: Appcolors.screenBgColor,
        body: Container(
          child: Column(
            children: [
              SizedBox(height: 50),
              SizedBox(
                height: 100,
                child: UserInfoCard(
                  userName: "Hi, Steven",
                  infoText: "Let’s make this day productive",
                ),
              ),
              Expanded(flex: 5, child: createTasksCategoryWidget()),
              Expanded(flex: 1, child: createTodayTasksListWidget()),
            ],
          ),
        ),
      ),
    );
  }

  Widget createTasksCategoryWidget() {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1,
      ),
      itemBuilder: (context, index) {
        return CategoryCardWidget(categoryModel: taskCategories[index]);
      },
      itemCount: taskCategories.length,
    );
  }

  Widget createTodayTasksListWidget() {
    return ListView.builder(
      itemBuilder: (context, index) {
        return Container(child: Text("hello"));
      },
      itemCount: 4,
    );
  }
}

