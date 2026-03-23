import 'package:flutter/material.dart';
import 'package:new_app/features/auth/auth_screen.dart';
import 'package:new_app/features/home/model/home_items.dart';
import 'package:new_app/shared/constants/app_colors.dart';

import '../booking/booking_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final List<BookingItem> items = BookingItem.getAll();
  int isSelected = 0;
  String selectedItemName = 'Chọn loại sân';

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Text(
                selectedItemName.toUpperCase(),
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
              ),

              /// GRID
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.78, // 🔑 đủ chỗ cho ảnh + text
                  ),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    final bool selected = isSelected == item.id;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          isSelected = item.id;
                          selectedItemName = item.name;
                        });
                      },
                      child: Column(
                        mainAxisSize: MainAxisSize.max, // 🔑 quan trọng
                        children: [
                          /// IMAGE
                          Expanded(
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(item.imagePath),
                                  fit: BoxFit.cover,
                                ),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: selected
                                      ? colors.secondary
                                      : colors.background,
                                  width: 3,
                                ),
                              ),
                              child: Icon(
                                Icons.check_circle,
                                size: 60,
                                color: selected
                                    ? colors.secondary
                                    : Colors.transparent,
                              ),
                            ),
                          ),

                          const SizedBox(height: 8),

                          /// TEXT
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Text(
                              item.name.toUpperCase(),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              /// BUTTON
              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors.secondary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: isSelected == 0
                        ? null
                        : () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => BookingScreen(
                                  booking: items.firstWhere(
                                    (item) => item.id == isSelected,
                                  ),
                                ),
                              ),
                            );
                          },
                    child: Text(
                      'Tiếp tục',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
