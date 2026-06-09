import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfileEntryScreen(),
    );
  }
}

class ProfileEntryScreen extends StatefulWidget {
  @override
  State<ProfileEntryScreen> createState() =>
      _ProfileEntryScreenState();
}

class _ProfileEntryScreenState
    extends State<ProfileEntryScreen> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController =
  TextEditingController();

  final TextEditingController ageController =
  TextEditingController();

  final TextEditingController matricController =
  TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Setup Profile"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            children: [

              TextFormField(
                controller: nameController,

                decoration: const InputDecoration(
                  labelText: "Full Name",
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null ||
                      value.isEmpty) {
                    return "Please enter your name";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: ageController,

                keyboardType:
                TextInputType.number,

                decoration: const InputDecoration(
                  labelText: "Age",
                  prefixIcon: Icon(Icons.cake),
                  border: OutlineInputBorder(),
                ),

                validator: (value) {

                  if (value == null ||
                      value.isEmpty) {
                    return "Please enter your age";
                  }

                  if (int.tryParse(value) ==
                      null) {
                    return "Age must be numeric";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: matricController,

                keyboardType:
                TextInputType.number,

                decoration: const InputDecoration(
                  labelText: "Matric Number",
                  prefixIcon: Icon(Icons.card_membership),
                  border: OutlineInputBorder(),
                ),

                validator: (value) {

                  if (value == null ||
                      value.isEmpty) {
                    return "Please enter your matric number";
                  }

                  if (int.tryParse(value) ==
                      null) {
                    return "Matric number must be in numeric";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 25),

              ElevatedButton(
                onPressed: () {

                  if (_formKey.currentState!
                      .validate()) {

                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (context) =>
                            ProfileScreen(
                              name:
                              nameController.text,
                              age:
                              ageController.text,
                              matric:
                              matricController.text,
                            ),
                      ),
                    );
                  }
                },

                child:
                const Text("Save data"),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {

  final String name;
  final String age;
  final String matric;

  const ProfileScreen({
    super.key,
    required this.name,
    required this.age,
    required this.matric,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile Registered"),
      ),

      body: Center(
        child: Card(
          elevation: 5,

          child: Padding(
            padding:
            const EdgeInsets.all(20),

            child: Column(
              mainAxisSize:
              MainAxisSize.min,

              children: [

                const Icon(
                  Icons.account_circle,
                  size: 80,
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: [
                    const Text(
                      "Name: ",
                      style: TextStyle(
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    Text(name),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: [
                    const Text(
                      "Age: ",
                      style: TextStyle(
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    Text(age),

                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.center,

                      children: [
                        const Text(
                          "Matric Number: ",
                          style: TextStyle(
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        Text(matric),
                  ],
                ),
              ],
            ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}