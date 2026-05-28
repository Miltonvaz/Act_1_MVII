import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:actividad_1/features/cars/domain/entities/car_entity.dart';
import 'package:actividad_1/features/cars/presentation/providers/car_provider.dart';
import 'package:actividad_1/core/widgets/dark_input_field.dart';

const Color _backgroundColor = Color(0xFF12141C);
const Color _primaryOrange = Color(0xFFEB4D25);
const Color _inputBgColor = Color(0xFF1E2028);
const Color _labelColor = Color(0xFF7A8194);

class CarFormPage extends StatefulWidget {
  final CarEntity? car;
  const CarFormPage({super.key, this.car});

  @override
  State<CarFormPage> createState() => _CarFormPageState();
}

class _CarFormPageState extends State<CarFormPage> {
  final _formKey = GlobalKey<FormState>();
  final ImagePicker _picker = ImagePicker();
  XFile? _pickedImage;

  late String _selectedMake;
  late String _selectedStatus;
  late TextEditingController _modelController;
  late TextEditingController _yearController;
  late TextEditingController _priceController;
  late TextEditingController _mileageController;
  late TextEditingController _colorController;

  final List<String> _makes = ['BMW', 'Mercedes-Benz', 'Audi', 'Toyota', 'Ford', 'Tesla', 'Volkswagen', 'Porsche'];
  final List<String> _statuses = ['Disponible', 'Reservado', 'Vendido'];

  @override
  void initState() {
    super.initState();
    _selectedMake = widget.car?.make ?? _makes[0];
    _selectedStatus = widget.car?.status ?? _statuses[0];
    _modelController = TextEditingController(text: widget.car?.model ?? '');
    _yearController = TextEditingController(text: widget.car?.year != 0 ? widget.car?.year.toString() : '2024');
    _priceController = TextEditingController(text: widget.car?.price != 0 ? widget.car?.price.toString() : '');
    _mileageController = TextEditingController(text: widget.car?.mileage.toString() ?? '0');
    _colorController = TextEditingController(text: widget.car?.color ?? '');
  }

  @override
  void dispose() {
    _modelController.dispose();
    _yearController.dispose();
    _priceController.dispose();
    _mileageController.dispose();
    _colorController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _pickedImage = image;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CarProvider>();

    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Agregar vehículo',
          style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: Colors.white.withOpacity(0.05),
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.white70, size: 20),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildLabel('IMAGEN DEL VEHÍCULO'),
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: _inputBgColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white.withOpacity(0.05)),
                    image: _pickedImage != null
                        ? DecorationImage(image: FileImage(File(_pickedImage!.path)), fit: BoxFit.cover)
                        : (widget.car?.imageUrl != null && widget.car!.imageUrl.isNotEmpty)
                            ? DecorationImage(image: NetworkImage(widget.car!.imageUrl), fit: BoxFit.cover)
                            : null,
                  ),
                  child: (_pickedImage == null && (widget.car?.imageUrl == null || widget.car!.imageUrl.isEmpty))
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.add_a_photo_outlined, color: _primaryOrange, size: 40),
                            SizedBox(height: 8),
                            Text('Toca para subir una foto', style: TextStyle(color: _labelColor)),
                          ],
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 32),

              _buildLabel('MARCA'),
              _buildDropdown(_makes, _selectedMake, (val) => setState(() => _selectedMake = val!)),
              const SizedBox(height: 24),

              DarkInputField(controller: _modelController, label: 'MODELO', hint: 'Ej: M3 Competition'),
              const SizedBox(height: 24),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: DarkInputField(controller: _yearController, label: 'AÑO', keyboardType: TextInputType.number)),
                  const SizedBox(width: 16),
                  Expanded(child: DarkInputField(controller: _priceController, label: 'PRECIO (USD)', keyboardType: TextInputType.number)),
                ],
              ),
              const SizedBox(height: 24),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: DarkInputField(controller: _mileageController, label: 'KILOMETRAJE', keyboardType: TextInputType.number)),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('ESTADO'),
                        _buildDropdown(_statuses, _selectedStatus, (val) => setState(() => _selectedStatus = val!)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              DarkInputField(controller: _colorController, label: 'COLOR', hint: 'Ej: Alpine White'),

              const SizedBox(height: 48),

              provider.uiState.isLoading
                  ? const Center(child: CircularProgressIndicator(color: _primaryOrange))
                  : SizedBox(
                      width: double.infinity,
                      height: 58,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primaryOrange,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          elevation: 0,
                        ),
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {

                            final carData = CarEntity(
                              id: widget.car?.id ?? 0,
                              make: _selectedMake,
                              model: _modelController.text,
                              year: int.tryParse(_yearController.text) ?? 0,
                              price: double.tryParse(_priceController.text) ?? 0.0,
                              mileage: int.tryParse(_mileageController.text) ?? 0,
                              status: _selectedStatus,
                              color: _colorController.text,
                              imageUrl: _pickedImage?.path ?? widget.car?.imageUrl ?? '',
                              fuelType: widget.car?.fuelType ?? 'Gasolina',
                            );

                            if (widget.car == null) {
                              await provider.createCar(carData);
                            } else {
                              await provider.updateCar(carData);
                            }
                            if (mounted && provider.uiState.errorMessage == null) {
                              Navigator.pop(context);
                            }
                          }
                        },
                        child: Text(
                          widget.car == null ? 'Agregar vehículo' : 'Actualizar vehículo',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(text, style: const TextStyle(color: _labelColor, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
    );
  }

  Widget _buildDropdown(List<String> items, String current, Function(String?) onChanged) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(color: _inputBgColor, borderRadius: BorderRadius.circular(14)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: current,
          isExpanded: true,
          dropdownColor: _inputBgColor,
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white54),
          style: const TextStyle(color: Colors.white, fontSize: 16),
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}