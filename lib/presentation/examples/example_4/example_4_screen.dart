import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

import 'cubit/example_4_cubit.dart';

class Example4Screen extends StatelessWidget {
  const Example4Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Example4Cubit(),
      child: const _Example4View(),
    );
  }
}

class _Example4View extends StatefulWidget {
  const _Example4View();

  @override
  State<_Example4View> createState() => _Example4ViewState();
}

class _Example4ViewState extends State<_Example4View> {
  final _viewController = LiquidGlassViewController();
  final _lensController = LiquidGlassController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Example 4')),
      body: LiquidGlassView(
        controller: _viewController,
        backgroundWidget: Image.network(
          "https://raw.githubusercontent.com/AhmeedGamil/liquid_glass_easy_assets/refs/heads/main/socotra_tree_1.png",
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
            width: 240,
            height: 200,
            magnification: 1,
            distortion: 0.25,
            draggable: true,
            distortionWidth: 70,
            chromaticAberration: 0.002,
            position: const LiquidGlassAlignPosition(
              alignment: Alignment.center,
            ),
            shape: RoundedRectangleShape(
              lightDirection: 140,
              lightIntensity: 1.5,
              borderWidth: 2,
              borderSoftness: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
