import 'package:flutter/material.dart';
import 'package:khedut_sahayak/services/firestore_service.dart';

class ApplicationFormPage extends StatefulWidget {
  final Map<String, dynamic> scheme;
  final String schemeId;

  const ApplicationFormPage({
    super.key,
    required this.scheme,
    required this.schemeId,
  });

  @override
  State<ApplicationFormPage> createState() => _ApplicationFormPageState();
}

class _ApplicationFormPageState extends State<ApplicationFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _fatherNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _landAreaController = TextEditingController();
  final _bankAccountController = TextEditingController();
  final _ifscController = TextEditingController();
  final _aadharController = TextEditingController();
  
  String? selectedGender;
  String? selectedCategory;
  DateTime? dateOfBirth;
  bool isLoading = false;

  final List<String> genders = ['Male', 'Female', 'Other'];
  final List<String> categories = ['General', 'OBC', 'SC', 'ST'];

  @override
  void dispose() {
    _nameController.dispose();
    _fatherNameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _landAreaController.dispose();
    _bankAccountController.dispose();
    _ifscController.dispose();
    _aadharController.dispose();
    super.dispose();
  }

  Future<void> _selectDateOfBirth() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 25)),
      firstDate: DateTime.now().subtract(const Duration(days: 365 * 100)),
      lastDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
    );
    if (picked != null && picked != dateOfBirth) {
      setState(() {
        dateOfBirth = picked;
      });
    }
  }

  Future<void> _submitApplication() async {
    if (!_formKey.currentState!.validate()) return;
    if (selectedGender == null) {
      _showSnackBar('Please select gender', Colors.red);
      return;
    }
    if (selectedCategory == null) {
      _showSnackBar('Please select category', Colors.red);
      return;
    }
    if (dateOfBirth == null) {
      _showSnackBar('Please select date of birth', Colors.red);
      return;
    }

    setState(() => isLoading = true);

    try {
      final applicationData = {
        'schemeId': widget.schemeId,
        'schemeTitle': widget.scheme['title'],
        'department': widget.scheme['department'],
        'applicantName': _nameController.text.trim(),
        'fatherName': _fatherNameController.text.trim(),
        'gender': selectedGender,
        'category': selectedCategory,
        'dateOfBirth': dateOfBirth,
        'phone': _phoneController.text.trim(),
        'address': _addressController.text.trim(),
        'landArea': _landAreaController.text.trim(),
        'bankAccount': _bankAccountController.text.trim(),
        'ifscCode': _ifscController.text.trim(),
        'aadharNumber': _aadharController.text.trim(),
      };

      await FirestoreService.submitApplication(applicationData);
      
      if (mounted) {
        _showSnackBar('Application submitted successfully!', Colors.green);
        Navigator.pop(context);
        Navigator.pop(context); // Go back to schemes list
      }
    } catch (e) {
      if (mounted) {
        _showSnackBar('Error submitting application: $e', Colors.red);
      }
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Application Form',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: _getDepartmentColor(widget.scheme['department']),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Scheme Info Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _getDepartmentColor(widget.scheme['department']).withAlpha(25),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _getDepartmentColor(widget.scheme['department']).withAlpha(76),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Applying for:',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.scheme['title'] ?? '',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Department: ${widget.scheme['department']}',
                      style: TextStyle(
                        fontSize: 14,
                        color: _getDepartmentColor(widget.scheme['department']),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'Personal Information',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),

              // Name Field
              _buildTextField(
                controller: _nameController,
                label: 'Full Name',
                icon: Icons.person,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your full name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Father's Name Field
              _buildTextField(
                controller: _fatherNameController,
                label: "Father's Name",
                icon: Icons.person_outline,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter your father's name";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Gender and Category Row
              Row(
                children: [
                  Expanded(
                    child: _buildDropdown(
                      value: selectedGender,
                      items: genders,
                      label: 'Gender',
                      icon: Icons.wc,
                      onChanged: (value) {
                        setState(() {
                          selectedGender = value;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildDropdown(
                      value: selectedCategory,
                      items: categories,
                      label: 'Category',
                      icon: Icons.category,
                      onChanged: (value) {
                        setState(() {
                          selectedCategory = value;
                        });
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Date of Birth Picker
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withAlpha(25),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ListTile(
                  leading: Icon(Icons.cake, color: Colors.green.shade600),
                  title: Text(
                    dateOfBirth == null 
                        ? 'Select Date of Birth' 
                        : 'DOB: ${_formatDate(dateOfBirth!)}',
                    style: TextStyle(
                      color: dateOfBirth == null ? Colors.grey.shade600 : Colors.black87,
                    ),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: _selectDateOfBirth,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Phone Field
              _buildTextField(
                controller: _phoneController,
                label: 'Phone Number',
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your phone number';
                  }
                  if (value.length != 10) {
                    return 'Please enter a valid 10-digit phone number';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Address Field
              _buildTextField(
                controller: _addressController,
                label: 'Address',
                icon: Icons.location_on,
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your address';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 24),

              const Text(
                'Additional Information',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),

              // Land Area Field
              _buildTextField(
                controller: _landAreaController,
                label: 'Land Area (in acres)',
                icon: Icons.landscape,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter land area';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Bank Account Field
              _buildTextField(
                controller: _bankAccountController,
                label: 'Bank Account Number',
                icon: Icons.account_balance,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter bank account number';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // IFSC Code Field
              _buildTextField(
                controller: _ifscController,
                label: 'IFSC Code',
                icon: Icons.code,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter IFSC code';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Aadhar Number Field
              _buildTextField(
                controller: _aadharController,
                label: 'Aadhar Number',
                icon: Icons.credit_card,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter Aadhar number';
                  }
                  if (value.length != 12) {
                    return 'Please enter a valid 12-digit Aadhar number';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 32),

              // Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isLoading ? null : _submitApplication,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _getDepartmentColor(widget.scheme['department']),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                  ),
                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          'Submit Application',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.green.shade600),
          labelText: label,
          labelStyle: TextStyle(color: Colors.green.shade600),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.green.shade600, width: 2),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
        validator: validator,
      ),
    );
  }

  Widget _buildDropdown({
    required String? value,
    required List<String> items,
    required String label,
    required IconData icon,
    required void Function(String?) onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: DropdownButtonFormField<String>(
        value: value,
        hint: Text(label),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.green.shade600),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
        ),
        items: items.map((item) {
          return DropdownMenuItem(
            value: item,
            child: Text(item),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }

  Color _getDepartmentColor(String? department) {
    switch (department) {
      case 'Agriculture':
        return Colors.green;
      case 'Horticulture':
        return Colors.orange;
      case 'Animal Husbandry':
        return Colors.blue;
      case 'Fisheries':
        return Colors.cyan;
      default:
        return Colors.grey;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
