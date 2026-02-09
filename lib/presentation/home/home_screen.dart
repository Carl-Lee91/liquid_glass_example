import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../examples/example_1/example_1_screen.dart';
import '../examples/example_2/example_2_screen.dart';
import '../examples/example_3/example_3_screen.dart';
import '../examples/example_4/example_4_screen.dart';
import '../examples/example_5/example_5_screen.dart';
import '../examples/example_6/example_6_screen.dart';
import 'cubit/home_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Liquid Glass Examples')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildMenuButton(
            context,
            'Example 1: Pause Icon',
            const Example1Screen(),
          ),
          _buildMenuButton(
            context,
            'Example 2: Weather Widget',
            const Example2Screen(),
          ),
          _buildMenuButton(
            context,
            'Example 3: Neon Background',
            const Example3Screen(),
          ),
          _buildMenuButton(
            context,
            'Example 4: Search Icon 1',
            const Example4Screen(),
          ),
          _buildMenuButton(
            context,
            'Example 5: Search Icon 2',
            const Example5Screen(),
          ),
          _buildMenuButton(
            context,
            'Example 6: Small Circle',
            const Example6Screen(),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuButton(BuildContext context, String title, Widget screen) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => screen),
          );
        },
        child: Text(title),
      ),
    );
  }
}
