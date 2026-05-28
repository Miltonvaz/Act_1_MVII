import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:actividad_1/core/navigation/app_routes.dart';
import 'package:actividad_1/features/cars/presentation/providers/car_provider.dart';
import 'package:actividad_1/features/cars/presentation/widgets/car_card.dart';

const Color _bgColor = Color(0xFF0F1115);
const Color _accentOrange = Color(0xFFEB4D25);
const Color _textMuted = Color(0xFF7A8194);

class CarPage extends StatefulWidget {
  const CarPage({super.key});

  @override
  State<CarPage> createState() => _CarPageState();
}

class _CarPageState extends State<CarPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<CarProvider>().fetchCars());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: SafeArea(
        child: Consumer<CarProvider>(
          builder: (context, provider, _) {
            final state = provider.uiState;

            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('AutoElite', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),

                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: TextField(
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Buscar marca, modelo, color...',
                        hintStyle: const TextStyle(color: _textMuted),
                        prefixIcon: const Icon(Icons.search, color: _textMuted),
                        filled: true,
                        fillColor: const Color(0xFF1E2028),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                      ),
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                    child: Row(
                      children: [
                        _buildFilterChip('Todos', isSelected: true),
                        const SizedBox(width: 12),
                        _buildFilterChip('Disponible'),
                        const SizedBox(width: 12),
                        _buildFilterChip('Reservado'),
                      ],
                    ),
                  ),
                ),

                if (state.isLoading)
                  const SliverFillRemaining(child: Center(child: CircularProgressIndicator(color: _accentOrange)))
                else if (state.cars.isEmpty)
                  const SliverFillRemaining(child: Center(child: Text('No hay autos', style: TextStyle(color: Colors.white))))
                else
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final car = state.cars[index];
                          return CarCard(
                            car: car,
                            onEdit: () => Navigator.pushNamed(context, AppRoutes.carForm, arguments: car),
                            onDelete: () => provider.deleteCar(car.id),
                          );
                        },
                        childCount: state.cars.length,
                      ),
                    ),
                  ),
                const SliverToBoxAdapter(child: SizedBox(height: 100)),
              ],
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: _accentOrange,
        onPressed: () => Navigator.pushNamed(context, AppRoutes.carForm),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildFilterChip(String label, {bool isSelected = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? _accentOrange : const Color(0xFF1E2028),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(label, style: TextStyle(color: isSelected ? Colors.white : _textMuted, fontWeight: FontWeight.bold)),
    );
  }
}