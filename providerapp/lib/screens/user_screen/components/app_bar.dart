import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Spacer(),
        CircleAvatar(
          radius: 32, // You can adjust the radius as needed
          backgroundColor: Colors.grey, // Optional, for a fallback background color
          child: ClipRRect(
            borderRadius: BorderRadius.circular(35),
            child: Image.network(
              "https://wallpapercave.com/wp/wp6522801.jpg",
              fit: BoxFit.cover,
              height: 70,
              width: 70,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) {
                  return child; // Image loaded successfully
                } else {
                  return const CircularProgressIndicator(); // Show a loader while the image is loading
                }
              },
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.error); // Show error icon if image fails to load
              },
            ),
          ),
        ),
        const Gap(20),
      ],
    );

  }
}
