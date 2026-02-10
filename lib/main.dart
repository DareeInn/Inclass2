import 'package:flutter/material.dart';

void main() => runApp(const ThemeDemoApp());

class ThemeDemoApp extends StatefulWidget {
  const ThemeDemoApp({super.key});
  @override
  State<ThemeDemoApp> createState() => _ThemeDemoAppState();
}

class _ThemeDemoAppState extends State<ThemeDemoApp> {
  bool isDark = false;

  ThemeData get _lightTheme => ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF3F5F7),
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF1976D2),
          secondary: Color(0xFFE0E0E0), // used by the circle/card
          surface: Colors.white,
        ),
        cardTheme: const CardThemeData(
          color: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
        ),
        useMaterial3: true,
      );

  ThemeData get _darkTheme => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF000000),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF1976D2),
          secondary: Colors.white, // circle becomes white in dark mode
          surface: Color(0xFF1F1F1F),
        ),
        cardTheme: const CardThemeData(
          color: Color(0xFF1F1F1F),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
        ),
        useMaterial3: true,
      );

  void _toggle(bool value) => setState(() => isDark = value);

  void _setTheme(bool dark) => setState(() => isDark = dark);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Theme Demo',
      debugShowCheckedModeBanner: false,
      theme: _lightTheme,
      darkTheme: _darkTheme,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      home: ThemeDemoScreen(
        isDark: isDark,
        onSwitch: _toggle,
        onSetTheme: _setTheme,
      ),
    );
  }
}

class ThemeDemoScreen extends StatelessWidget {
  final bool isDark;
  final ValueChanged<bool> onSwitch;
  final ValueChanged<bool> onSetTheme;

  const ThemeDemoScreen({
    super.key,
    required this.isDark,
    required this.onSwitch,
    required this.onSetTheme,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Theme Demo'),
        backgroundColor: theme.colorScheme.surface,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // ======== Top Info Card (with phone icon & text) ========
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                child: Column(
                  children: [
                    Icon(Icons.phone_iphone,
                        size: 36, color: theme.colorScheme.primary),
                    const SizedBox(height: 12),
                    Text(
                      'Mobile App Development Testing',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Demonstrating theme switching with smooth animations',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 20),
                    // Animated circle matching Part 2 requirement
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeInOut,
                      height: 120,
                      width: 120,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.secondary,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ======== Theme Settings Card (sun • switch • moon + label) ========
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Theme Settings',
                          style: theme.textTheme.titleMedium),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Icon(Icons.wb_sunny_rounded, size: 24),
                        Switch(
                          value: isDark,
                          onChanged: onSwitch,
                          activeColor: theme.colorScheme.primary,
                        ),
                        const Icon(Icons.nightlight_round, size: 24),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        isDark ? 'Dark Mode' : 'Light Mode',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ======== Bottom buttons: Light | Dark ========
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => onSetTheme(false),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          isDark ? theme.colorScheme.surface : theme.colorScheme.primary,
                      foregroundColor:
                          isDark ? theme.colorScheme.onSurface : Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Light'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => onSetTheme(true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          isDark ? theme.colorScheme.primary : theme.colorScheme.surface,
                      foregroundColor:
                          isDark ? Colors.white : theme.colorScheme.onSurface,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Dark'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}