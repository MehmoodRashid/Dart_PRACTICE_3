// Mehmood Rashid
// 2380237


import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Responsive Layout',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ResponsiveHomePage(),
    );
  }
}

class ResponsiveHomePage extends StatelessWidget {
  const ResponsiveHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions using MediaQuery
    final size = MediaQuery.of(context).size;
    final isLandscape = size.width > size.height;

    // Scaling factors based on screen size
    final double avatarScale = isLandscape ? 0.3 : 0.4;
    final double buttonTextScale = isLandscape ? 0.05 : 0.04;
    final double spacingScale = isLandscape ? 0.03 : 0.02;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Responsive App'),
      ),
      body: Center(
        // Use LayoutBuilder for even better control, or stick with MediaQuery
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Define breakpoint for tablet or landscape orientation
            if (constraints.maxWidth > 600) {
              return Padding(
                padding: EdgeInsets.all(constraints.maxWidth * spacingScale),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Avatar and button stacked vertically in their own column
                    _buildAvatarAndButtonColumn(context, constraints, avatarScale, buttonTextScale),
                  ],
                ),
              );
            } else {
              // Phone/Portrait layout: Column with Avatar above Button
              return Padding(
                padding: EdgeInsets.all(constraints.maxWidth * spacingScale),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Pass constraints and scale values
                    _buildAvatarAndButtonColumn(context, constraints, avatarScale, buttonTextScale),
                  ],
                ),
              );
            }
          },
        ),
      ),
    );
  }

  // Reusable function for the avatar and button combination
  Widget _buildAvatarAndButtonColumn(BuildContext context, BoxConstraints constraints, double avatarScale, double buttonTextScale) {
    return Column(
      mainAxisSize: MainAxisSize.min, // Keep it compact
      children: [
        CircleAvatar(
          // Use scaling factor for avatar radius
          radius: constraints.maxWidth * avatarScale / 2,
          backgroundColor: Colors.blue,
          child: Icon(
            Icons.person,
            size: constraints.maxWidth * avatarScale * 0.6,
            color: Colors.white,
          ),
        ),
        // Add dynamic spacing
        SizedBox(height: constraints.maxHeight * 0.03),
        ElevatedButton(
          onPressed: () {
            // Add button action here
            print('Profile button pressed!');
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white70, // Consistent with light style
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
          child: Text(
            'Edit Profile',
            style: TextStyle(
              color: Colors.black,
              // Scale button text size
              fontSize: constraints.maxWidth * buttonTextScale,
            ),
          ),
        ),
      ],
    );
  }
}