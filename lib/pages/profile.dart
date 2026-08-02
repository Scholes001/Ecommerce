import 'package:ecommerce_app/pages/onboarding.dart';
import 'package:ecommerce_app/services/auth.dart';
import 'package:ecommerce_app/services/database.dart';
import 'package:ecommerce_app/services/shared_pref.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/widget/support_widget.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:random_string/random_string.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  String? image, name, email;
  final ImagePicker _picker = ImagePicker();
  File? selectedImage;
  Future<void> getthesharedpref() async {
    String? id = await SharedPreferenceHelper().getUserId();
    Map<String, dynamic>? userData = await DatabaseMethods().getUserDetails(
      id!,
    );
    setState(() {
      image = userData?['Image'];
      name = userData?['Name'];
      email = userData?['Email'];
    });
  }

  @override
  void initState() {
    getthesharedpref();
    super.initState();
  }

  Future getImage() async {
    var image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      selectedImage = File(image.path);
      uploadItem();
      setState(() {});
    }
  }

  Future<void> uploadItem() async {
    if (selectedImage != null) {
      String addId = randomAlphaNumeric(10);
      Reference firebaseStorageRef = FirebaseStorage.instance
          .ref()
          .child("blogImage")
          .child(addId);
      final UploadTask task = firebaseStorageRef.putFile(selectedImage!);
      var downloadUrl = await (await task).ref.getDownloadURL();
      await SharedPreferenceHelper().saveUserImage(downloadUrl);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xfff2f2f2),
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text("Profile", style: AppWidget.boldTextFieldStyle()),
      ),
      backgroundColor: Color(0xfff2f2f2),
      body: image == null
          ? selectedImage != null
                ? const Center(child: CircularProgressIndicator())
                : null
          : GestureDetector(
              onTap: () {
                getImage();
              },
              child: Container(
                child: Center(
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 68,
                        backgroundImage: selectedImage != null
                            ? FileImage(selectedImage!)
                            : (image != null
                                  ? NetworkImage(image!) as ImageProvider
                                  : null),
                      ),
                      SizedBox(height: 20.0),
                      Container(
                        margin: EdgeInsets.only(left: 20.0, right: 20.0),
                        child: Material(
                          elevation: 3.0,
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            padding: EdgeInsets.only(
                              left: 10.0,
                              right: 10.0,
                              top: 10.0,
                              bottom: 10.0,
                            ),
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.person_outline, size: 35.0),
                                SizedBox(width: 10.0),
                                Column(
                                  children: [
                                    Text(
                                      "Name",
                                      style: AppWidget.lightTextFieldStyle(),
                                    ),
                                    Text(
                                      name!,
                                      style: AppWidget.semiboldTextFieldStyle(),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20.0),
                      Container(
                        margin: EdgeInsets.only(left: 20.0, right: 20.0),
                        child: Material(
                          elevation: 3.0,
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            padding: EdgeInsets.only(
                              left: 10.0,
                              right: 10.0,
                              top: 10.0,
                              bottom: 10.0,
                            ),
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.mail_outline, size: 35.0),
                                SizedBox(width: 10.0),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Email",
                                      style: AppWidget.lightTextFieldStyle(),
                                    ),
                                    Text(
                                      email!,
                                      style: AppWidget.semiboldTextFieldStyle(),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20.0),
                      GestureDetector(
                        onTap: () async {
                          await AuthMethods().SignOut().then((value) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Onboarding(),
                              ),
                            );
                          });
                        },
                        child: Container(
                          margin: EdgeInsets.only(left: 20.0, right: 20.0),
                          child: Material(
                            elevation: 3.0,
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              padding: EdgeInsets.only(
                                left: 10.0,
                                right: 10.0,
                                top: 10.0,
                                bottom: 10.0,
                              ),
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.logout, size: 35.0),
                                  SizedBox(width: 10.0),
                                  Text(
                                    "LogOut",
                                    style: AppWidget.semiboldTextFieldStyle(),
                                  ),
                                  Spacer(),
                                  Icon(Icons.arrow_forward_ios_outlined),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20.0),
                      GestureDetector(
                        onTap: () async {
                          await AuthMethods().deleteuser().then((value) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Onboarding(),
                              ),
                            );
                          });
                        },
                        child: Container(
                          margin: EdgeInsets.only(left: 20.0, right: 20.0),
                          child: Material(
                            elevation: 3.0,
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              padding: EdgeInsets.only(
                                left: 10.0,
                                right: 10.0,
                                top: 10.0,
                                bottom: 10.0,
                              ),
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.delete_outline, size: 35.0),
                                  SizedBox(width: 10.0),
                                  Text(
                                    "Delete Account",
                                    style: AppWidget.semiboldTextFieldStyle(),
                                  ),
                                  Spacer(),
                                  Icon(Icons.arrow_forward_ios_outlined),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
