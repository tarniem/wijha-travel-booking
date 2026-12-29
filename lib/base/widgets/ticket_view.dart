import 'package:flutter/material.dart';
import 'package:tickets_app/base/res/styles/app_styles.dart';

class TicketView extends StatelessWidget {
  final Map<String, dynamic> ticket;
  final bool isColor; // true = Ivory/Gold theme, false = Navy/Gold theme
  final bool wholeScreen; // Added to fix the "named parameter" error

  const TicketView({
    super.key,
    required this.ticket,
    this.isColor = false,
    this.wholeScreen = false,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SizedBox(
      // If wholeScreen is true, take full width; otherwise, take 85%
      width: wholeScreen ? double.infinity : size.width * 0.85,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Top Part: Flight Path
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isColor ? Colors.white : AppStyles.navy,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    _buildAirportCode(ticket["from"]["code"], isColor),
                    const Spacer(),
                    _buildFlightIcon(isColor),
                    const Spacer(),
                    _buildAirportCode(ticket["to"]["code"], isColor),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(ticket["from"]["name"], style: _subStyle(isColor)),
                    Text(ticket["flying_time"], style: _subStyle(isColor, isBold: true)),
                    Text(ticket["to"]["name"], style: _subStyle(isColor)),
                  ],
                ),
              ],
            ),
          ),
          // Divider Section (The "Punched" Ticket Look)
          Container(
            color: isColor ? Colors.white : AppStyles.navy,
            child: Row(
              children: [
                _buildHole(isLeft: true),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return Flex(
                        direction: Axis.horizontal,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(
                          (constraints.constrainWidth() / 10).floor(),
                              (index) => SizedBox(
                            width: 5,
                            height: 1,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: isColor
                                    ? AppStyles.sand
                                    : Colors.white.withOpacity(0.3),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                _buildHole(isLeft: false),
              ],
            ),
          ),
          // Bottom Part: Date & Time
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isColor ? Colors.white : AppStyles.gold,
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildInfoColumn(ticket["date"] ?? "N/A", "DATE", isColor),
                _buildInfoColumn(ticket["departure_time"], "DEPARTURE", isColor),
                _buildInfoColumn(ticket["number"].toString(), "GATE", isColor),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- Helper Methods ---

  Widget _buildAirportCode(String code, bool isColor) => Text(
    code,
    style: AppStyles.headLineStyle3.copyWith(
      color: isColor ? AppStyles.navy : Colors.white,
      fontSize: 20,
    ),
  );

  Widget _buildFlightIcon(bool isColor) => Icon(
    Icons.local_airport_rounded,
    color: isColor ? AppStyles.gold : Colors.white,
    size: 24,
  );

  TextStyle _subStyle(bool isColor, {bool isBold = false}) => TextStyle(
    color: isColor ? AppStyles.secondaryTextColor : Colors.white.withOpacity(0.8),
    fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
    fontSize: 12,
  );

  Widget _buildHole({required bool isLeft}) => SizedBox(
    height: 20,
    width: 10,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: AppStyles.ivory,
        borderRadius: BorderRadius.only(
          topRight: isLeft ? const Radius.circular(10) : Radius.zero,
          bottomRight: isLeft ? const Radius.circular(10) : Radius.zero,
          topLeft: !isLeft ? const Radius.circular(10) : Radius.zero,
          bottomLeft: !isLeft ? const Radius.circular(10) : Radius.zero,
        ),
      ),
    ),
  );

  Widget _buildInfoColumn(String top, String bottom, bool isColor) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        top,
        style: AppStyles.headLineStyle4.copyWith(
          color: isColor ? AppStyles.navy : Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      Text(bottom, style: _subStyle(isColor)),
    ],
  );
}