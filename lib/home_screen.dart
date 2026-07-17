import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'database_helper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  TextEditingController updateNameController=TextEditingController();
  TextEditingController updateEmailController=TextEditingController();

  File? selectedImage;

  // Future<void> pickImage() async {
  //   final ImagePicker picker = ImagePicker();
  //   XFile? image = await picker.pickImage(
  //     source: ImageSource.gallery,
  //   );
  //   if (image != null) {
  //     setState(() {
  //       selectedImage = File(image.path);
  //     });
  //   }
  // }

  List<Map<String, dynamic>> users = [];

  Future<void> loadUsers() async {

    users = await DatabaseHelper().getUsers();

    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'Users',
        ),
      ),

      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                radius: 25,
                backgroundImage: FileImage(
                  File(
                    users[index]['image'],
                  ),
                ),
              ),
              title: Text(
                users[index]['name'],
              ),
              subtitle: Text(
                users[index]['email'],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [

                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () {

                      //selectedImage = null;
                      updateNameController.text = users[index]['name'];
                      updateEmailController.text = users[index]['email'];

                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        builder: (context) {
                          return StatefulBuilder(
                            builder: (context, setBottomState) {
                              return Padding(
                                padding: EdgeInsets.only(
                                  left: 15,
                                  right: 15,
                                  top: 15,
                                  bottom: MediaQuery.of(context)
                                      .viewInsets
                                      .bottom +
                                      75,
                                ),

                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [

                            //         GestureDetector(
                            //           onTap: () async {
                            //             final ImagePicker picker = ImagePicker();
                            //               XFile? image = await picker.pickImage(
                            //               source: ImageSource.gallery,
                            //             );
                            //
                            //               if (image != null) {
                            //
                            //   setBottomState(() {
                            //   selectedImage = File(image.path);
                            //   });
                            //   }
                            //   },
                            //
                            // child: CircleAvatar(
                            //   radius: 50,
                            //
                            //   backgroundImage:
                            //   selectedImage != null ? FileImage(selectedImage!,)
                            //       : FileImage(
                            //     File(
                            //     users[index]
                            //                 ['image'],
                            //               ),
                            //             ),
                            //           ),
                            //         ),

                                    Stack(
                                      children: [

                                        CircleAvatar(
                                          radius: 50,
                                          backgroundImage:
                                          selectedImage != null
                                              ? FileImage(selectedImage!)
                                              : FileImage(
                                            File(
                                              users[index]['image'],
                                            ),
                                          ),
                                        ),

                                        Positioned(
                                          bottom: 0,
                                          right: 0,
                                          child:
                                          GestureDetector(
                                            onTap: () async {

                                              final ImagePicker picker = ImagePicker();
                                              XFile? image = await picker.pickImage(
                                                source: ImageSource.gallery,
                                              );

                                              if (image != null) {

                                                setBottomState(() {
                                                  selectedImage = File(image.path);
                                                });

                                              }
                                            },
                                            child: const CircleAvatar(
                                              radius: 15,
                                              backgroundColor: Colors.blue,
                                              child: Icon(
                                                Icons.edit,
                                                color: Colors.white,
                                                size: 18,
                                              ),
                                            ),
                                          ),
                                        ),

                                      ],
                                    ),
                                    const SizedBox(height: 20),

                                    TextField(
                                      controller:
                                      updateNameController,
                                      decoration:
                                      const InputDecoration(
                                        labelText: "Name",
                                        border:
                                        OutlineInputBorder(),
                                      ),
                                    ),

                                    const SizedBox(height: 10),

                                    TextField(
                                      controller:
                                      updateEmailController,
                                      decoration:
                                      const InputDecoration(
                                        labelText: "Email",
                                        border:
                                        OutlineInputBorder(),
                                      ),
                                    ),

                                    const SizedBox(height: 20),

                                    ElevatedButton(
                                      onPressed: () async {

                                        await DatabaseHelper()
                                            .updateUser(
                                          id: users[index]['id'],
                                          name: updateNameController.text,
                                          email: updateEmailController.text,
                                          imagePath: selectedImage != null ? selectedImage!.path : users[index]['image'],
                                        );

                                        Navigator.pop(
                                          context,
                                        );

                                        await loadUsers();
                                      },

                                      child: const Text(
                                        "Update",
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  ),

                  IconButton(onPressed: () async {
                     DatabaseHelper().deleteUser(users[index]['id']);
                     await loadUsers();
                  }, icon: Icon(Icons.delete)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}