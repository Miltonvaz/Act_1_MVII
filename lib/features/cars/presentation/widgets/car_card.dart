import 'dart:io';
import 'package:flutter/material.dart';
import 'package:actividad_1/features/cars/domain/entities/car_entity.dart';
import 'package:actividad_1/core/widgets/custom_icon_button.dart';

const Color _cardColor = Color(0xFF16181F);
const Color _textMuted = Color(0xFF7A8194);
const Color _accentOrange = Color(0xFFEB4D25);

class CarCard extends StatelessWidget {
  final CarEntity car;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const CarCard({
    super.key,
    required this.car,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final Color badgeIconColor = Colors.black.withOpacity(0.5);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                child: _buildImage(car.imageUrl),
              ),

              Positioned(
                top: 16, left: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF5A9B93).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFF5A9B93).withOpacity(0.5)),
                  ),
                  child: Text(
                    car.status.toUpperCase(), 
                    style: const TextStyle(color: Color(0xFF00FFC2), fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.5)
                  ),
                ),
              ),

              Positioned(
                top: 16, right: 16,
                child: Row(
                  children: [
                    CustomIconButton(icon: Icons.edit_outlined, bgColor: badgeIconColor, onTap: onEdit),
                    const SizedBox(width: 8),
                    CustomIconButton(icon: Icons.delete_outline, bgColor: badgeIconColor, onTap: onDelete),
                  ],
                ),
              ),

              Positioned(
                bottom: 16, left: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: badgeIconColor, 
                    borderRadius: BorderRadius.circular(12)
                  ),
                  child: Text(
                    car.year.toString(), 
                    style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        car.make.toUpperCase(), 
                        style: const TextStyle(color: _textMuted, fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 1.5)
                      ),
                      const SizedBox(height: 6),
                      Text(
                        car.model, 
                        style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${car.fuelType} · ${car.color}', 
                        style: const TextStyle(color: _textMuted, fontSize: 15)
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '\$ ${car.price.toStringAsFixed(0)}', 
                      style: const TextStyle(color: _accentOrange, fontSize: 24, fontWeight: FontWeight.w900)
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${car.mileage} km', 
                      style: const TextStyle(color: _textMuted, fontSize: 15, fontWeight: FontWeight.w500)
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage(String url) {
    return SizedBox(
      height: 220,
      width: double.infinity,
      child: url.isEmpty 
        ? _buildPlaceholder()
        : url.startsWith('http')
          ? Image.network(
              url,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _buildPlaceholder(),
            )
          : Image.file(
              File(url),
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _buildPlaceholder(),
            ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      color: Colors.grey[900],
      child: const Center(
        child: Icon(Icons.directions_car_filled, size: 60, color: _textMuted),
      ),
    );
  }
}