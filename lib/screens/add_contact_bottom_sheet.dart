import 'dart:io';

import 'package:contact/core/app_colors.dart';
import 'package:contact/models/contact_model.dart';
import 'package:contact/screens/contact_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';

class AddContactBottomSheet extends StatefulWidget {
  final Function(ContactModel) onAdd;
  const AddContactBottomSheet({super.key, required this.onAdd});

  @override
  State<AddContactBottomSheet> createState() => _AddContactBottomSheetState();
}

class _AddContactBottomSheetState extends State<AddContactBottomSheet> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneContrller = TextEditingController();
  final ImagePicker picker = ImagePicker();
  File? selectedImage;
  Future<void> pickImage() async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.blue,
                borderRadius: .circular(20),
                border: Border.all(color: AppColors.gold),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: pickImage,
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: .circular(20),
                      ),
                      child: selectedImage == null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Lottie.asset(
                                "assets/animations/image_picker.json",
                                fit: BoxFit.cover,
                              ),
                            )
                          : ClipRRect(
                              borderRadius: .circular(20),
                              child: Image.file(
                                selectedImage!,
                                fit: BoxFit.cover,
                              ),
                            ),
                    ),
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          nameController.text.isEmpty
                              ? "User Name"
                              : nameController.text,
                          style: TextStyle(
                            color: AppColors.gold,
                            fontSize: 18,
                            fontWeight: .bold,
                          ),
                        ),
                        Divider(),
                        Text(
                          emailController.text.isEmpty
                              ? "example@email.com"
                              : emailController.text,
                          style: TextStyle(color: AppColors.white),
                        ),
                        Divider(),
                        Text(
                          phoneContrller.text.isEmpty
                              ? "=+200000000000"
                              : phoneContrller.text,
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // SizedBox(height: 20),
            //Lottie.asset("assets/animations/image_picker.json", height: 90),
            SizedBox(height: 20),
            TextField(
              controller: nameController,
              onChanged: (value) {
                setState(() {});
              },
              decoration: InputDecoration(
                hintText: "Enter User Name",
                filled: true,
                fillColor: Colors.transparent,
                enabledBorder: OutlineInputBorder(
                  borderRadius: .circular(16),
                  borderSide: BorderSide(color: AppColors.gold),
                ),
                hintStyle: TextStyle(color: AppColors.gold),
              ),
              style: TextStyle(color: AppColors.white),
            ),
            SizedBox(height: 15),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              onChanged: (value) {
                setState(() {});
              },
              decoration: InputDecoration(
                hintText: "Enter User Email",
                filled: true,
                fillColor: Colors.transparent,
                enabledBorder: OutlineInputBorder(
                  borderRadius: .circular(16),
                  borderSide: BorderSide(color: AppColors.gold),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: .circular(16),
                  borderSide: BorderSide(color: AppColors.gold),
                ),
                hintStyle: TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: phoneContrller,
              keyboardType: TextInputType.phone,
              onChanged: (value) {
                setState(() {});
              },
              decoration: InputDecoration(
                hintText: "Enter User Phone",
                filled: true,
                fillColor: Colors.transparent,
                enabledBorder: OutlineInputBorder(
                  borderRadius: .circular(16),
                  borderSide: BorderSide(color: AppColors.gold),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: .circular(16),
                  borderSide: BorderSide(color: AppColors.gold),
                ),
                hintStyle: TextStyle(color: AppColors.gold),
              ),
              style: TextStyle(color: Colors.white),
            ),
            SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.gold,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () {
                  if (selectedImage == null) return;
                  widget.onAdd(
                    ContactModel(
                      name: nameController.text,
                      email: emailController.text,
                      phone: phoneContrller.text,
                      image: selectedImage!.path,
                    ),
                  );
                  //Navigator.pop(context);
                },
                child: Text(
                  "Enter User",
                  style: TextStyle(
                    color: AppColors.blue,
                    fontSize: 18,
                    fontWeight: .bold,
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
