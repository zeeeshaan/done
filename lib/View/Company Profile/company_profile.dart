import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:currency_picker/currency_picker.dart';
import 'package:country_code_picker/country_code_picker.dart';

import '../../Widgets/custom_button.dart';
import '../../Widgets/custom_text_field.dart';
import '../../consts/colors.dart';
import '../../provider/currency_provider.dart';
import '../../provider/unit_provider.dart';
import '../Home/home_screen.dart';
import 'payment_method.dart';

class CompanyProfile extends StatefulWidget {
  const CompanyProfile({super.key});

  @override
  State<CompanyProfile> createState() => _CompanyProfileState();
}

class _CompanyProfileState extends State<CompanyProfile> {
  final _picker = ImagePicker();
  File? _selectedImage;

  final _companyController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _businessTypeController = TextEditingController();
  final _taxController = TextEditingController();
  final _feeController = TextEditingController();
  final _websiteController = TextEditingController();

  String countryCode = '+1';

  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _selectedImage = File(picked.path);
      });
    }
  }

  Future<void> _saveCompanyProfile() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final currencyProvider = Provider.of<CurrencyProvider>(context, listen: false);
    final unitProvider = Provider.of<UnitProvider>(context, listen: false);

    final profileData = {
      'companyName': _companyController.text,
      'email': _emailController.text,
      'phone': '$countryCode ${_phoneController.text}',
      'address': _addressController.text,
      'currency': currencyProvider.selectedCurrency,
      'unit': unitProvider.selectedUnit,
      'businessType': _businessTypeController.text,
      'tax': _taxController.text,
      'fee': _feeController.text,
      'website': _websiteController.text,
      'timestamp': FieldValue.serverTimestamp(),
    };

    await FirebaseFirestore.instance.collection('company_profiles').doc(uid).set(profileData);
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final screenWidth = media.size.width;
    final screenHeight = media.size.height;

    return Consumer2<CurrencyProvider, UnitProvider>(
      builder: (context, currencyProvider, unitProvider, child) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: AppColors.primaryOrange,
            title: const Text("Company Profile", style: TextStyle(color: Colors.white)),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(screenWidth * 0.04),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        height: screenHeight * 0.15,
                        width: screenWidth * 0.3,
                        decoration: BoxDecoration(
                          color: AppColors.primaryOrange,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: _selectedImage != null
                            ? ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.file(_selectedImage!, fit: BoxFit.cover),
                        )
                            : const Icon(Icons.upload, color: Colors.white, size: 30),
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.03),
                    Expanded(
                      child: Column(
                        children: [
                          CustomTextField(
                            controller: _companyController,
                            hintText: 'Company',
                            prefixIcon: Icons.house,
                            color: AppColors.textfieldColor,
                          ),
                          SizedBox(height: 10),
                          CustomTextField(
                            controller: _emailController,
                            hintText: 'Company email',
                            prefixIcon: Icons.email,
                            color: AppColors.textfieldColor,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                Row(
                  children: [
                    CountryCodePicker(
                      onChanged: (code) => countryCode = code.dialCode ?? '+1',
                      initialSelection: 'US',
                    ),
                    Expanded(
                      child: CustomTextField(
                        controller: _phoneController,
                        hintText: 'Phone Number',
                        prefixIcon: Icons.phone,
                        color: AppColors.textfieldColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                CustomTextField(
                  controller: _addressController,
                  hintText: 'Address',
                  prefixIcon: Icons.location_on,
                  color: AppColors.textfieldColor,
                ),
                SizedBox(height: 15),
                GestureDetector(
                  onTap: () {
                    showCurrencyPicker(
                      context: context,
                      showCurrencyCode: true,
                      onSelect: (currency) {
                        currencyProvider.setCurrency(currency.code);
                      },
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: AppColors.textfieldColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Text(currencyProvider.selectedCurrency, style: TextStyle(fontSize: 16)),
                        const Spacer(),
                        const Icon(Icons.arrow_drop_down),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 15),
                DropdownButtonFormField<String>(
                  value: unitProvider.selectedUnit,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: AppColors.textfieldColor,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  items: ['US (Imperial)', 'Metric'].map((String unit) {
                    return DropdownMenuItem(value: unit, child: Text(unit));
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) unitProvider.setUnit(value);
                  },
                ),
                SizedBox(height: 15),
                CustomTextField(
                  controller: _businessTypeController,
                  hintText: 'Power washing',
                  prefixIcon: Icons.cleaning_services,
                  color: AppColors.textfieldColor,
                ),
                SizedBox(height: 15),
                CustomTextField(
                  controller: _taxController,
                  hintText: 'Tax percentage (0 to 100)',
                  prefixIcon: Icons.percent,
                  color: AppColors.textfieldColor,
                ),
                SizedBox(height: 15),
                CustomTextField(
                  controller: _feeController,
                  hintText: 'Convenience fee percentage (0 to 100)',
                  prefixIcon: Icons.percent,
                  color: AppColors.textfieldColor,
                ),
                SizedBox(height: 15),
                CustomTextField(
                  controller: _websiteController,
                  hintText: 'Website Url',
                  prefixIcon: Icons.link,
                  color: AppColors.textfieldColor,
                ),
                SizedBox(height: 20),
                CustomButton(
                  width: double.infinity,
                  text: "Add Business",
                  onPressed: () async {
                    await _saveCompanyProfile();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const HomeScreen()),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
