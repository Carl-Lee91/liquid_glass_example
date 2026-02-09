import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

import 'cubit/example_6_cubit.dart';

class Example6Screen extends StatelessWidget {
  const Example6Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Example6Cubit(),
      child: const _Example6View(),
    );
  }
}

class _Example6View extends StatefulWidget {
  const _Example6View();

  @override
  State<_Example6View> createState() => _Example6ViewState();
}

class _Example6ViewState extends State<_Example6View> {
  final _viewController = LiquidGlassViewController();
  final _lensController = LiquidGlassController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Example 6')),
      body: LiquidGlassView(
        controller: _viewController,
        backgroundWidget: Image.network(
          "https://raw.githubusercontent.com/AhmeedGamil/liquid_glass_easy_assets/refs/heads/main/socotra_tree_3.jpg",
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        ),
        pixelRatio: 1,
        useSync: true,
        realTimeCapture: true,
        refreshRate: LiquidGlassRefreshRate.deviceRefreshRate,
        children: [
          LiquidGlass(
            controller: _lensController,
            width: 150,
            height: 150,
            magnification: 1,
            distortion: 0.075,
            draggable: true,
            outOfBoundaries: true,
            distortionWidth: 50,
            chromaticAberration: 0.002,
            position: const LiquidGlassAlignPosition(
              alignment: Alignment.center,
            ),
            shape: RoundedRectangleShape(
              lightDirection: 140,
              lightIntensity: 1.5,
              borderWidth: 2,
              borderSoftness: 1.5,
              cornerRadius: 75,
            ),
          ),
        ],
      ),
    );
  }
}
