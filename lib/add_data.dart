import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sqf_lite/database_helper.dart';

import 'home_screen.dart';

class AddData extends StatefulWidget {
  const AddData({super.key});

  @override
  State<AddData> createState() => _AddDataState();
}

class _AddDataState extends State<AddData> {

  File? image;

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  Future<void> pickImage() async {

    final ImagePicker picker = ImagePicker();

    XFile? pickedImage = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedImage != null) {

      setState(() {
        image = File(pickedImage.path);
      });

      print(
        "Image Path: ${pickedImage.path}",
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blue,
        title: const Text('Add Data'),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            const SizedBox(height: 20),

            Stack(
              children: [

                CircleAvatar(
                  radius: 50,
                  backgroundImage:
                  image != null
                      ? FileImage(image!)
                      : null,
                  child: image == null
                      ? const Icon(
                    Icons.person,
                    size: 50,
                  )
                      : null,
                ),

                Positioned(
                  bottom: 0,
                  right: 10,
                  child: CircleAvatar(
                    radius: 18,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      iconSize: 20,
                      icon: const Icon(
                        Icons.add_circle,
                      ),
                      onPressed: () async {
                        await pickImage();
                      },
                    ),
                  ),
                ),

              ],
            ),

            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: ()async {
                  try {
                    await DatabaseHelper().insertImage(
                      name: nameController.text,
                      email: emailController.text,
                      imagePath: image!.path,
                    );

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomeScreen(),
                      ),
                    );

                  } catch (e) {
                    print(e);
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'insert failed',
                          ),
                        ));
                  }

                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  minimumSize:
                  const Size(double.infinity, 45),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Add',
                  style: TextStyle(
                    color: Colors.white,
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