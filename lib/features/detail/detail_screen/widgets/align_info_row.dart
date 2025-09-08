import 'package:flutter/material.dart';

class AlignInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  const AlignInfoRow({super.key, 
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Иконка
          Icon(icon, size: 20, color: Colors.grey[600]),
          SizedBox(width: 12),
          
          // Метка с фиксированной шириной
          Container(
            width: 160, // Фиксированная ширина для выравнивания
            child: Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
          ),
          
          SizedBox(width: 8),
          
          // Значение
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            decoration: BoxDecoration(color: valueColor, borderRadius: BorderRadius.circular(8)),
            child: Text(
              value,
              style: TextStyle(
                fontSize: 16,
                color: valueColor != null ? Colors.white : Colors.black,
              ),
            ),
          ),
          Expanded(child: SizedBox(height: 5,))
        ],
      ),
    );
  }
}
