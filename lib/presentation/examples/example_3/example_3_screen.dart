import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

import 'cubit/example_3_cubit.dart';

class Example3Screen extends StatelessWidget {
  const Example3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Example3Cubit(),
      child: const _Example3View(),
    );
  }
}

class _Example3View extends StatefulWidget {
  const _Example3View();

  @override
  State<_Example3View> createState() => _Example3ViewState();
}

class _Example3ViewState extends State<_Example3View> {
  final _viewController = LiquidGlassViewController();
  // final _lensController = LiquidGlassController(); // Not used in this example

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Example 3')),
      body: LiquidGlassView(
        controller: _viewController,
        backgroundWidget: Image.network(
          "https://raw.githubusercontent.com/AhmeedGamil/liquid_glass_easy_assets/refs/heads/main/neon.png",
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
            position: const LiquidGlassAlignPosition(
              alignment: Alignment.center,
            ),
            width: 250,
            height: 250,
            magnification: 1,
            enableInnerRadiusTransparent: false,
            diagonalFlip: 0,
            distortion: 0.0875,
            distortionWidth: 80,
            chromaticAberration: 0.002,
            draggable: true,
            outOfBoundaries: true,
            blur: LiquidGlassBlur(sigmaX: 0, sigmaY: 0),
            shape: SuperellipseShape(
              curveExponent: 3,
              borderWidth: 1,
              borderSoftness: 1,
              lightIntensity: 1,
              lightDirection: 0,
            ),
          ),
        ],
      ),
    );
  }
}
