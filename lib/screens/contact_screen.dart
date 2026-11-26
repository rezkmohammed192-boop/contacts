import 'dart:io';

import 'package:contact/core/app_colors.dart';
import 'package:contact/models/contact_model.dart';
import 'package:contact/screens/add_contact_bottom_sheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ContactScreen extends StatefulWidget {
  final List<ContactModel> contacts;
  const ContactScreen({super.key, required this.contacts,});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  late List<ContactModel> contacts;
  @override
  void initState() {
    super.initState();
    contacts = widget.contacts;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blue,
      appBar: AppBar(
        backgroundColor: AppColors.blue,
        title: Image.asset(
          "assets/images/route.png",
          alignment: .topLeft,
          height: 40,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: contacts.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: .56,
          ),
          itemBuilder: (context, index) {
            ContactModel contact = contacts[index];
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(18),
                        ),
                        child: Image.file(
                          File(contact.image),
                          height: 160,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        left: 8,
                        bottom: 8,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.gold,
                            borderRadius: .circular(12),
                          ),
                          child: Text(
                            contact.name,
                            style: TextStyle(fontWeight: .bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        Icon(Icons.email, size: 18, color: AppColors.blue),
                        SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            contact.email,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.blue,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        Icon(Icons.phone, size: 18, color: AppColors.blue),
                        SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            contact.phone,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.blue,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Spacer(),
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: SizedBox(
                      width: double.infinity,
                      height: 45,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.red,
                          foregroundColor: AppColors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: .circular(12),
                          ),
                        ),

                        onPressed: () {
                          setState(() {
                            contacts.removeAt(index);
                          });
                          if (contacts.isEmpty) {
                            Navigator.pop(context);
                          }
                        },
                        icon: Icon(Icons.delete),
                        label: Text("Delete"),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      floatingActionButton: contacts.length<6?FloatingActionButton(backgroundColor: AppColors.gold,child: Icon(Icons.add,color: AppColors.blue,),onPressed: () async{
        showModalBottomSheet(context: context,isScrollControlled: true,backgroundColor: AppColors.blue ,builder: (_){
          return AddContactBottomSheet(onAdd:(contact){
            setState(() {
              contacts.add(contact);
            });
          },);
        });
      },):null
    );
  }
}
