import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:travelgo/core/providers/api_provider.dart';
import 'package:travelgo/data/models/destination.dart';

class EditDestinationScreen extends ConsumerStatefulWidget {
  final Destination destination;
  const EditDestinationScreen({super.key, required this.destination});

  @override
  ConsumerState<EditDestinationScreen> createState() => _EditDestinationScreenState();
}

class _EditDestinationScreenState extends ConsumerState<EditDestinationScreen> {
  final _formKey = GlobalKey<FormState>();
  
  late String _name;
  late String _category;
  late String _location;
  late String _description;
  late double _budget;
  
  XFile? _imageFile;
  final ImagePicker _picker = ImagePicker();
  bool _isLoading = false;

  final List<String> _categories = ['Pantai', 'Gunung', 'Budaya', 'Sejarah', 'Kuliner', 'Diving', 'Hotel', 'Restoran'];

  @override
  void initState() {
    super.initState();
    _name = widget.destination.name;
    _category = widget.destination.category;
    // ensure category is in the list
    if (!_categories.contains(_category)) {
      _categories.add(_category);
    }
    _location = widget.destination.location;
    _description = widget.destination.description;
    _budget = widget.destination.estimatedBudget;
  }

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imageFile = pickedFile;
      });
    }
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      setState(() => _isLoading = true);

      try {
        List<int>? imageBytes;
        String? imageName;
        if (_imageFile != null) {
          imageBytes = await _imageFile!.readAsBytes();
          imageName = _imageFile!.name;
        }

        final repo = ref.read(destinationRepositoryProvider);
        await repo.updateDestination(widget.destination.id, {
          'name': _name,
          'category': _category,
          'location': _location,
          'description': _description,
          'estimated_budget': _budget,
        }, imageBytes: imageBytes, imageName: imageName);
        
        ref.invalidate(destinationsProvider);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Destinasi berhasil diperbarui!')),
          );
          context.pop();
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: $e')),
          );
        }
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Destination'),
        backgroundColor: Colors.amber.shade700,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Image Picker Section
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade400, style: BorderStyle.solid),
                  ),
                  child: _imageFile != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: kIsWeb 
                              ? Image.network(_imageFile!.path, fit: BoxFit.cover)
                              : Image.file(File(_imageFile!.path), fit: BoxFit.cover),
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: widget.destination.imageUrl.startsWith('http')
                              ? Image.network(widget.destination.imageUrl, fit: BoxFit.cover)
                              : Image.asset(widget.destination.imageUrl, fit: BoxFit.cover),
                        ),
                ),
              ),
              const SizedBox(height: 8),
              const Center(child: Text('Tap image to change', style: TextStyle(color: Colors.grey, fontSize: 12))),
              const SizedBox(height: 20),

              // Form Fields
              TextFormField(
                initialValue: _name,
                decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
                validator: (val) => val == null || val.isEmpty ? 'Required' : null,
                onSaved: (val) => _name = val!,
              ),
              const SizedBox(height: 16),
              
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
                value: _category,
                items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                onChanged: (val) => setState(() => _category = val!),
              ),
              const SizedBox(height: 16),

              TextFormField(
                initialValue: _location,
                decoration: const InputDecoration(labelText: 'Location', border: OutlineInputBorder()),
                validator: (val) => val == null || val.isEmpty ? 'Required' : null,
                onSaved: (val) => _location = val!,
              ),
              const SizedBox(height: 16),

              TextFormField(
                initialValue: _budget.toString(),
                decoration: const InputDecoration(labelText: 'Estimated Budget', border: OutlineInputBorder()),
                keyboardType: TextInputType.number,
                validator: (val) => val == null || val.isEmpty ? 'Required' : null,
                onSaved: (val) => _budget = double.tryParse(val!) ?? 0,
              ),
              const SizedBox(height: 16),

              TextFormField(
                initialValue: _description,
                decoration: const InputDecoration(labelText: 'Description', border: OutlineInputBorder()),
                maxLines: 4,
                validator: (val) => val == null || val.isEmpty ? 'Required' : null,
                onSaved: (val) => _description = val!,
              ),
              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: _isLoading ? null : _submit,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.amber.shade700,
                  foregroundColor: Colors.white,
                ),
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Update Destination', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
