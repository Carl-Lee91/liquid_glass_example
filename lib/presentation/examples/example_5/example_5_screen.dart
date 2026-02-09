import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

import 'cubit/example_5_cubit.dart';

class Example5Screen extends StatelessWidget {
  const Example5Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Example5Cubit(),
      child: const _Example5View(),
    );
  }
}

class _Example5View extends StatefulWidget {
  const _Example5View();

  @override
  State<_Example5View> createState() => _Example5ViewState();
}

class _Example5ViewState extends State<_Example5View> {
  final _viewController = LiquidGlassViewController();
  final _lensController = LiquidGlassController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Example 5')),
      body: LiquidGlassView(
        controller: _viewController,
        backgroundWidget: Image.network(
          "https://raw.githubusercontent.com/AhmeedGamil/liquid_glass_easy_assets/refs/heads/main/socotra_tree_2.jpg",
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
            distortion: 0.1,
            draggable: true,
            outOfBoundaries: true,
            distortionWidth: 70,
            chromaticAberration: 0.002,
            position: const LiquidGlassAlignPosition(
              alignment: Alignment.center,
            ),
            shape: SuperellipseShape(
              lightDirection: 140,
              lightIntensity: 1.5,
              borderWidth: 2,
              borderSoftness: 1.5,
              curveExponent: 4,
            ),
          ),
        ],
      ),
    );
  }
}
