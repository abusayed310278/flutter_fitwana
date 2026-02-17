import 'dart:io';

import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/features/profile/services/custom_image_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;
import 'package:fitwnata_app/features/profile/controllers/profile_controller.dart';
import 'package:fitwnata_app/features/auth/models/user_model.dart';
import 'package:intl/intl.dart';

// --- CONSTANTS for easy styling ---
const Color kPrimaryColor = Color(0xFF1B7B7B);
const Color kLightTealColor = Color(0xFFE0F2F2);
const Color kTextColorPrimary = Color(0xFF1E232C);
const Color kTextColorSecondary = Color(0xFF838BA1);
const Color kScreenBackground = Color(0xFFF7F8F8);

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final ProfileController _profileController = Get.find();
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _usernameController;
  late TextEditingController _dateOfBirthController;
  late TextEditingController _weightController;
  late TextEditingController _heightController;
  String? _selectedGender;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  void _initializeControllers() {
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _usernameController = TextEditingController();
    _phoneController = TextEditingController();
    _dateOfBirthController = TextEditingController();
    _weightController = TextEditingController();
    _heightController = TextEditingController();

    // Initialize with current values when profile loads
    // Prioritize profile data over user data
    if (_profileController.profile.value != null) {
      final profile = _profileController.profile.value!;
      _usernameController.text = profile.username ?? '';
      if(profile.dateOfBirth==null){
        print('what is my date of birth${profile.dateOfBirth}');
      }else{
        _dateOfBirthController.text = DateFormat("dd/MM/yyyy").format(DateTime.parse(profile.dateOfBirth!));
      }
      _selectedGender = profile.gender;
      if (profile.weightKg != null) {
        _weightController.text = profile.weightKg.toString();
      }
      if (profile.heightCm != null) {
        _heightController.text = profile.heightCm.toString();
      }
    } else if (_profileController.user.value != null) {
      // Fallback to user data if no profile data
      final user = _profileController.user.value!;
      _nameController.text = user.name!;
      _emailController.text = user.email!;
      _usernameController.text = user.profile!.username ?? '';
      _dateOfBirthController.text = user.profile!.dateOfBirth ?? '';
      _selectedGender = user.profile!.gender;
      if (user.profile!.weightKg != null) {
        _weightController.text = user.profile!.weightKg.toString();
      }
      if (user.profile!.heightCm != null) {
        _heightController.text = user.profile!.heightCm.toString();
      }
    }

    // Always set name and email from user data (as they're required)
    if (_profileController.user.value != null) {
      final user = _profileController.user.value!;
      _nameController.text = user.name!;
      _emailController.text = user.email!;
      _phoneController.text = user.phone ?? '';

    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _usernameController.dispose();
    _dateOfBirthController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    _profileController.profileImage.value = File("");
    super.dispose();
  }

  // Save profile changes
  Future<void> _saveProfile() async {
    if (_formKey.currentState!.validate()) {
      // Prepare data to send based on backend validation rules
      final Map<String, dynamic> updateData = {};

      // Always include name and email from user data
      if (_nameController.text.isNotEmpty) {
        updateData['name'] = _nameController.text;
      }
      if (_phoneController.text.isNotEmpty) {
        updateData['phone'] = _phoneController.text;
      }

      // Only add fields that have values
      if (_usernameController.text.isNotEmpty) {
        updateData['username'] = _usernameController.text;
      }

      if (_selectedGender != null) {
        updateData['gender'] = _selectedGender;
      }

      if (_dateOfBirthController.text.isNotEmpty) {
        String input = _dateOfBirthController.text.trim();
        DateTime? parsedDate;

        try {
          // Try yyyy-MM-dd first
          parsedDate = DateFormat("yyyy-MM-dd").parseStrict(input);
        } catch (_) {
          try {
            // Then try dd/MM/yyyy
            parsedDate = DateFormat("dd/MM/yyyy").parseStrict(input);
          } catch (_) {
            parsedDate = null;
          }
        }

        if (parsedDate != null) {
          updateData['date_of_birth'] = DateFormat("dd-MM-yyyy").format(parsedDate);
        } else {
          debugPrint("⚠️ Invalid date format: $input");
        }
      }



      if (_weightController.text.isNotEmpty) {
        try {
          updateData['weight_kg'] = double.parse(_weightController.text);
        } catch (e) {
          // Handle invalid number format
          Get.snackbar(
            'Error',
            'Please enter a valid weight',
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
          return;
        }
      }

      if (_heightController.text.isNotEmpty) {
        try {
          updateData['height_cm'] = double.parse(_heightController.text);
        } catch (e) {
          // Handle invalid number format
          Get.snackbar(
            'Error',
            'Please enter a valid height',
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
          return;
        }
      }

      final success = await _profileController.updateProfile(updateData);
      if (success) {
        // Get.snackbar(
        //   'Success',
        //   'Profile updated successfully',
        //   backgroundColor: Colors.green,
        //   colorText: Colors.white,
        // );
        // Go back to profile screen after successful update
        Get.close(1);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kScreenBackground,
      appBar: AppBar(
        backgroundColor: kScreenBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: kTextColorPrimary),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Edit Profile',
          style: TextStyle(
            color: kTextColorPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [

          Obx(() {
            return  _profileController.isLoading.value==true?Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Center(child: CircularProgressIndicator(color: AppColors.circularProgressColor,),),
            ):  TextButton(
              onPressed: _saveProfile,
              child: Text(
                'Save',
                style: TextStyle(
                  color: kPrimaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          },),

        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildProfileHeader(),
                const SizedBox(height: 30),
                _buildEditProfileForm(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Obx(() {
      final avatarUrl = _profileController.avatarUrl.value;


      return Center(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
         CircleAvatar(
        radius: 50,
          backgroundImage:avatarUrl.isNotEmpty? NetworkImage(avatarUrl):_profileController.profileImage.value.isAbsolute?FileImage(_profileController.profileImage.value):AssetImage(
            'assets/images/profile.jpg',
          ),
          onBackgroundImageError: (exception, stackTrace) {
            // Handle network image error
          },
        ),
            Positioned(
              bottom: -2,
              right: -2,
              child: InkWell(
                onTap: () async {
                  File? image = await pickImage(context);
                  if (image != null) {
                    _profileController.profileImage.value = image;
                    final formData = dio.FormData.fromMap({
                      "profile_photo_url": await dio.MultipartFile.fromFile(
                        _profileController.profileImage.value.path,
                        filename: _profileController.profileImage.value.path.split('/').last, // optional filename
                      ),
                    });
                    _profileController.uploadAvatar(formData);
                  }
                },
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.camera_alt,
                      color: kPrimaryColor, size: 18),
                ),
              ),
            )
          ],
        ),
      );
    });
  }

  Widget _buildEditProfileForm() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildNameField(),
          const SizedBox(height: 16),
          _buildEmailField(),
          const SizedBox(height: 16),
          _buildPhoneField(),
          const SizedBox(height: 16),
          _buildUsernameField(),
          const SizedBox(height: 16),
          _buildGenderField(),
          const SizedBox(height: 16),
          _buildWeightField(),
          const SizedBox(height: 16),
          _buildHeightField(),
          const SizedBox(height: 16),
          _buildDateOfBirthField(),
        ],
      ),
    );
  }

  Widget _buildNameField() {
    return TextFormField(
      controller: _nameController,
      decoration: InputDecoration(
        labelText: 'Name',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your name';
        }
        return null;
      },
    );
  }

  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailController,
      enabled: false, // Email is typically not editable
      decoration: InputDecoration(
        labelText: 'Email',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
    );
  }
  Widget _buildPhoneField() {
    return TextFormField(
      controller: _phoneController,
      decoration: InputDecoration(
        labelText: 'Phone',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
    );
  }

  Widget _buildUsernameField() {
    return TextFormField(
      controller: _usernameController,
      decoration: InputDecoration(
        labelText: 'Username',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
    );
  }

  Widget _buildGenderField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Gender',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: kTextColorPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildGenderOption('male', 'Male', Icons.male),
            _buildGenderOption('female', 'Female', Icons.female),
            _buildGenderOption('other', 'Other', Icons.transgender),
          ],
        ),
      ],
    );
  }

  Widget _buildGenderOption(String value, String label, IconData icon) {
    final isSelected = _selectedGender == value;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedGender = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryColor : kLightTealColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? Colors.white : kTextColorSecondary,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : kTextColorSecondary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeightField() {
    return TextFormField(
      controller: _weightController,
      decoration: InputDecoration(
        labelText: 'Weight (kg)',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
      keyboardType: TextInputType.number,
      validator: (value) {
        if (value != null && value.isNotEmpty) {
          try {
            final weight = double.parse(value);
            if (weight < 30 || weight > 300) {
              return 'Weight must be between 30 and 300 kg';
            }
          } catch (e) {
            return 'Please enter a valid number';
          }
        }
        return null;
      },
    );
  }

  Widget _buildHeightField() {
    return TextFormField(
      controller: _heightController,
      decoration: InputDecoration(
        labelText: 'Height (cm)',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
      keyboardType: TextInputType.number,
      validator: (value) {
        if (value != null && value.isNotEmpty) {
          try {
            final height = double.parse(value);
            if (height < 100 || height > 250) {
              return 'Height must be between 100 and 250 cm';
            }
          } catch (e) {
            return 'Please enter a valid number';
          }
        }
        return null;
      },
    );
  }

  Widget _buildDateOfBirthField() {
    return TextFormField(
      controller: _dateOfBirthController,
      decoration: InputDecoration(
        labelText: 'Date of Birth',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        suffixIcon: IconButton(
          icon: const Icon(Icons.calendar_today),
          onPressed: _selectDate,
        ),
      ),
      readOnly: true,
      onTap: _selectDate,
    );
  }

  Future<void> _selectDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      setState(() {
        _dateOfBirthController.text =
        pickedDate.toIso8601String().split('T')[0];
      });
    }
  }
}