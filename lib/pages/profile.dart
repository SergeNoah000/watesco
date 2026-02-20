import 'package:application/auth/controller/profile_controller.dart';
import 'package:application/auth/model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF81C784),
        title: const Center(
          child: Text(
            "Profile",
            style: TextStyle(
              fontSize: 25,
              color: Colors.white,
              fontWeight: FontWeight.w500,
              letterSpacing: 1,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
            padding: const EdgeInsets.all(9.0),
            child: FutureBuilder(
              future: controller.getUserData(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done) {
                  if (snapshot.hasData) {
                    UserModel user = snapshot.data as UserModel;
                    //controller
                    final name = TextEditingController(text: user.name);
                    final surname = TextEditingController(text: user.surname);
                    final email = TextEditingController(text: user.email);
                    final phone = TextEditingController(text: user.phone);
                    final address = TextEditingController(text: user.address);
                    final password = TextEditingController(text: user.password);
                    final sector = TextEditingController(text: user.sector);
                    return Column(
                      children: [
                        Stack(
                          children: [
                            SizedBox(
                              width: 120,
                              height: 120,
                              child: ClipRRect(
                                  borderRadius: BorderRadius.circular(100),
                                  child: const Image(
                                      image: AssetImage(
                                          "lib/assets/profile.jpg"))),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 30,
                        ),
                        Form(
                            child: Column(
                          children: [
                            Container(
                              margin: const EdgeInsets.all(8),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.grey.shade100,
                              ),
                              child: TextFormField(
                                controller: name,
                                decoration: const InputDecoration(
                                  //icon: Icon(Icons.mail),
                                  prefixIcon:
                                      Icon(Icons.person_outline_outlined),
                                  border: InputBorder.none,
                                  hintText: "Nom",
                                  //border: OutlineInputBorder()
                                ),
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.all(8),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.grey.shade100,
                              ),
                              child: TextFormField(
                                controller: surname,
                                decoration: const InputDecoration(
                                  //icon: Icon(Icons.person),
                                  prefixIcon:
                                      Icon(Icons.person_outline_outlined),
                                  border: InputBorder.none,
                                  hintText: "Prenom",
                                ),
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.all(8),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.grey.shade100,
                              ),
                              child: TextFormField(
                                controller: email,
                                readOnly: true,
                                decoration: const InputDecoration(
                                  //icon: Icon(Icons.mail),
                                  prefixIcon: Icon(Icons.mail_outline_outlined),
                                  border: InputBorder.none,
                                  hintText: "Email",
                                ),
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.all(8),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.grey.shade100,
                              ),
                              child: TextFormField(
                                controller: address,
                                decoration: const InputDecoration(
                                  //icon: Icon(Icons.person),
                                  prefixIcon:
                                      Icon(Icons.location_city_outlined),
                                  border: InputBorder.none,
                                  hintText: "Localisation",
                                ),
                              ),
                            ),

                            Container(
                              margin: const EdgeInsets.all(8),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.grey.shade100,
                              ),
                              child: TextFormField(
                                controller: phone,
                                decoration: const InputDecoration(
                                  //icon: Icon(Icons.person),
                                  prefixIcon: Icon(Icons.phone),
                                  border: InputBorder.none,
                                  hintText: "Telephone",
                                ),
                              ),
                            ),
                            Obx(
                              () => Container(
                                margin: const EdgeInsets.all(8),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: Colors.grey.shade100,
                                ),
                                child: TextFormField(
                                  controller: password,
                                  readOnly: true,
                                  obscureText: controller.hidePassword.value,
                                  decoration: InputDecoration(
                                    //icon: Icon(Icons.lock),
                                    prefixIcon: const Icon(Icons.lock_outlined),
                                    border: InputBorder.none,
                                    hintText: "Mot de passe",
                                    suffixIcon: Obx(
                                      () => IconButton(
                                        onPressed: () =>
                                            controller.hidePassword.value =
                                                !controller.hidePassword.value,
                                        icon: Icon(
                                          controller.hidePassword.value
                                              ? Icons.visibility_off
                                              : Icons.visibility,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            //Login botton
                            Container(
                              height: 55,
                              width: MediaQuery.of(context).size.width * .9,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: const Color(0xFF81C784),
                              ),
                              child: TextButton(
                                  onPressed: () async {
                                    final userData = UserModel(
                                      id: user.id,
                                      name: name.text.trim(),
                                      surname: surname.text.trim(),
                                      email: email.text.trim(),
                                      address: address.text.trim(),
                                      phone: phone.text.trim(),
                                      sector: sector.text.trim(),
                                      password: password.text.trim(),
                                    );

                                    await controller.updateRecord(userData);
                                  },
                                  child: const Text(
                                    "MODIFIER",
                                    style: TextStyle(color: Colors.white),
                                  )),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                          ],
                        ))
                      ],
                    );
                  } else if (snapshot.hasError) {
                    return Center(child: Text(snapshot.error.toString()));
                  } else {
                    return const Center(
                        child: Text("Une erreur c'est produite"));
                  }
                } else {
                  return const Center(child: CircularProgressIndicator());
                }
              },
            )),
      ),
    );
  }
}
