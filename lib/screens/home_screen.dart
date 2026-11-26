import 'package:contact/core/app_colors.dart';
import 'package:contact/screens/add_contact_bottom_sheet.dart';
import 'package:contact/screens/contact_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blue,
      appBar: AppBar(
        backgroundColor: AppColors.blue,
        //centerTitle: true,
        title: Image.asset(
          "assets/images/route.png",
          height: 35,
          alignment: .topLeft,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Container(
          alignment: .center,
          child: Column(
            //crossAxisAlignment: .center,
            children: [
              Spacer(),
              Lottie.asset(
                "assets/animations/empty_list.json",
                width: 180,
                height: 180,
                repeat: true,
              ),
              SizedBox(height: 20),
              Text(
                "There is No Contacts Added Here",
                textAlign: .center,
                style: TextStyle(
                  color: AppColors.gold,
                  fontSize: 18,
                  fontWeight: .w600,
                ),
              ),
              Spacer(),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.gold,
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: AppColors.blue,
            builder: (context) {
              return AddContactBottomSheet(
                onAdd: (contact) {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ContactScreen(contacts: [contact]),
                    ),
                  );
                },
              );
            },
          );
        },
        child: Icon(Icons.add, color: AppColors.blue),
      ),
    );
  }
}
