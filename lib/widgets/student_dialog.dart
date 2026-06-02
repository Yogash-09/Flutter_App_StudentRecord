import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/student_model.dart';
import '../theme/app_theme.dart';

class StudentDialog extends StatefulWidget {
  final Student? student;
  final int? index;
  final Function(Student, int?) onSave;

  const StudentDialog({
    super.key,
    this.student,
    this.index,
    required this.onSave,
  });

  @override
  State<StudentDialog> createState() => _StudentDialogState();
}

class _StudentDialogState extends State<StudentDialog> {
  late TextEditingController nameController;
  late TextEditingController ageController;
  late TextEditingController departmentController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.student?.name ?? '');
    ageController = TextEditingController(text: widget.student?.age.toString() ?? '');
    departmentController = TextEditingController(text: widget.student?.department ?? '');
  }

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    departmentController.dispose();
    super.dispose();
  }

  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Student name is required";
    }
    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value.trim())) {
      return "Name must contain only alphabets";
    }
    return null;
  }

  String? validateAge(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Age is required";
    }
    final age = int.tryParse(value.trim());
    if (age == null || age < 1 || age > 120) {
      return "Please enter a valid age";
    }
    return null;
  }

  String? validateDepartment(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Department is required";
    }
    return null;
  }

  void _saveStudent() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final student = Student(
      name: nameController.text.trim(),
      age: int.parse(ageController.text.trim()),
      department: departmentController.text.trim(),
      imagePath: widget.student?.imagePath,
    );

    widget.onSave(student, widget.index);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.student != null;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// HEADER
                Text(
                  isEditing ? "Edit Student" : "Add New Student",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 24),

                /// NAME FIELD
                TextFormField(
                  controller: nameController,
                  validator: validateName,
                  decoration: InputDecoration(
                    labelText: "Student Name",
                    prefixIcon: const Icon(Icons.person_rounded),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                /// AGE FIELD
                TextFormField(
                  controller: ageController,
                  validator: validateAge,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Age",
                    prefixIcon: const Icon(Icons.cake_rounded),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                /// DEPARTMENT FIELD
                TextFormField(
                  controller: departmentController,
                  validator: validateDepartment,
                  decoration: InputDecoration(
                    labelText: "Department",
                    prefixIcon: const Icon(Icons.school_rounded),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 28),

                /// BUTTONS
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          "Cancel",
                          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _saveStudent,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          isEditing ? "Update" : "Add",
                          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                        ),
                      ),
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
