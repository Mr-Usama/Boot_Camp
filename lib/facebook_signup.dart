import 'package:flutter/material.dart';

class FacebookSignup extends StatefulWidget {
  const FacebookSignup({super.key});

  @override
  State<FacebookSignup> createState() => _FacebookSignupState();
}

class _FacebookSignupState extends State<FacebookSignup> {
  final firstNameController = TextEditingController();
  final surNameController = TextEditingController();
  String? selectedDay;
  String? selectedMonth;
  String? selectedYear;
  String? selectedGender;
  final emailAddressController = TextEditingController();
  final passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    firstNameController.dispose();
    surNameController.dispose();
    emailAddressController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10),
                  Text(
                    'Get Started on Facebook with a Meta Account',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 10),
                  Text('All fields are required unless marked as optional.'),
                  SizedBox(height: 10),
                  Text(
                    'Name',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: firstNameController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your first name';
                            }
                            if (value.length < 3) {
                              return 'First name must be at least 3 characters';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: 'First name',
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: Colors.grey,
                                width: 1.5,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: Colors.grey,
                                width: 2.0,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          controller: surNameController,
                          validator: (value) {
                            if (value == null ||
                                (value.isEmpty &&
                                    firstNameController.text.isNotEmpty)) {
                              return 'Please enter your surname';
                            }
                            if (value.isNotEmpty && value.length < 3) {
                              return 'Surname must be at least 3 characters';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: 'Surname',
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: Colors.grey,
                                width: 1.5,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: Colors.grey,
                                width: 2.0,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Date of birth',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      // Day Dropdown
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            labelText: 'Day',
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: Colors.grey,
                                width: 1.5,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: Colors.grey,
                                width: 2.0,
                              ),
                            ),
                          ),
                          items:
                              List.generate(
                                    31,
                                    (index) => (index + 1).toString(),
                                  )
                                  .map(
                                    (day) => DropdownMenuItem(
                                      value: day,
                                      child: Text(day),
                                    ),
                                  )
                                  .toList(),
                          validator: (value) {
                            if (firstNameController.text.isNotEmpty &&
                                surNameController.text.isNotEmpty &&
                                (value == null || value.isEmpty)) {
                              return 'Please select Day';
                            }
                            return null;
                          },
                          onChanged: (value) {
                            setState(() {
                              selectedDay = value;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 10),

                      // Month Dropdown
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            labelText: 'Month',
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: Colors.grey,
                                width: 1.5,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: Colors.grey,
                                width: 2.0,
                              ),
                            ),
                          ),
                          items:
                              [
                                    'Jan',
                                    'Feb',
                                    'Mar',
                                    'Apr',
                                    'May',
                                    'Jun',
                                    'Jul',
                                    'Aug',
                                    'Sep',
                                    'Oct',
                                    'Nov',
                                    'Dec',
                                  ]
                                  .map(
                                    (month) => DropdownMenuItem(
                                      value: month,
                                      child: Text(month),
                                    ),
                                  )
                                  .toList(),
                          validator: (value) {
                            if (firstNameController.text.isNotEmpty &&
                                surNameController.text.isNotEmpty &&
                                selectedDay != null &&
                                (value == null || value.isEmpty)) {
                              return 'Please select Month';
                            }
                            return null;
                          },
                          onChanged: (value) {
                            setState(() {
                              selectedMonth = value;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 10),

                      // Year Dropdown
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            labelText: 'Year',
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: Colors.grey,
                                width: 1.5,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: Colors.grey,
                                width: 2.0,
                              ),
                            ),
                          ),
                          items:
                              List.generate(
                                    27,
                                    (index) => (2026 - index).toString(),
                                  )
                                  .map(
                                    (year) => DropdownMenuItem(
                                      value: year,
                                      child: Text(year),
                                    ),
                                  )
                                  .toList(),
                          validator: (value) {
                            if (firstNameController.text.isNotEmpty &&
                                surNameController.text.isNotEmpty &&
                                selectedDay != null &&
                                selectedMonth != null &&
                                (value == null || value.isEmpty)) {
                              return 'Please select Year';
                            }
                            return null;
                          },
                          onChanged: (value) {
                            setState(() {
                              selectedYear = value;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),

                  Text(
                    'Gender',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: 'Select your Gender',
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: Colors.grey,
                          width: 1.5,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: Colors.grey,
                          width: 2.0,
                        ),
                      ),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'Female', child: Text('Female')),
                      DropdownMenuItem(value: 'Male', child: Text('Male')),
                      DropdownMenuItem(value: 'Custom', child: Text('Custom')),
                    ],
                    validator: (value) {
                      if (firstNameController.text.isNotEmpty &&
                          surNameController.text.isNotEmpty &&
                          selectedDay != null &&
                          selectedMonth != null &&
                          selectedYear != null &&
                          (value == null || value.isEmpty)) {
                        return 'Please select Gender';
                      }
                      return null;
                    },
                    onChanged: (value) {
                      setState(() {
                        selectedGender = value;
                      });
                    },
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Email address',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: emailAddressController,
                    validator: (value) {
                      final emailRegex = RegExp(
                        r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$',
                      );
                      if (value == null ||
                          (value.isEmpty &&
                              firstNameController.text.isNotEmpty &&
                              surNameController.text.isNotEmpty &&
                              selectedDay != null &&
                              selectedMonth != null &&
                              selectedYear != null &&
                              selectedGender != null)) {
                        return 'Please enter your email address';
                      }
                      if (value.isNotEmpty && !emailRegex.hasMatch(value)) {
                        return 'Please enter a valid email address (e.g., user@example.com)';
                      }
                      if (value == 'test@gmail.com') {
                        return 'User already exists';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      hintText: 'Email address',
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: Colors.grey,
                          width: 1.5,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: Colors.grey,
                          width: 2.0,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Password',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: passwordController,
                    obscureText: true,
                    validator: (value) {
                      if (value == null ||
                          (value.isEmpty &&
                              firstNameController.text.isNotEmpty &&
                              surNameController.text.isNotEmpty &&
                              selectedDay != null &&
                              selectedMonth != null &&
                              selectedYear != null &&
                              selectedGender != null &&
                              emailAddressController.text.isNotEmpty)) {
                        return 'Please enter your password';
                      }
                      if (value.isNotEmpty &&
                          (value.length < 6 || value.length > 8)) {
                        return 'Password must be between 6 and 8 characters';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      hintText: 'Password',
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: Colors.grey,
                          width: 1.5,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: Colors.grey,
                          width: 2.0,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Confirm Password',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    obscureText: true,
                    validator: (value) {
                      if (value == null ||
                          (value.isEmpty &&
                              firstNameController.text.isNotEmpty &&
                              surNameController.text.isNotEmpty &&
                              selectedDay != null &&
                              selectedMonth != null &&
                              selectedYear != null &&
                              selectedGender != null &&
                              emailAddressController.text.isNotEmpty &&
                              passwordController.text.isNotEmpty)) {
                        return 'Please confirm your password';
                      }
                      if (value.isNotEmpty &&
                          value != passwordController.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      hintText: 'Confirm Password',
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: Colors.grey,
                          width: 1.5,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: Colors.grey,
                          width: 2.0,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Success'),
                            content: const Text(
                              'Account created successfully!',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.of(context).pop(),
                                child: const Text('OK'),
                              ),
                            ],
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: const Text('Sign Up'),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
