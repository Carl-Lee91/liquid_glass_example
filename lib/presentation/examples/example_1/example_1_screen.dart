import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

import 'cubit/example_1_cubit.dart';

class Example1Screen extends StatelessWidget {
  const Example1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Example1Cubit(),
      child: const _Example1View(),
    );
  }
}

class _Example1View extends StatefulWidget {
  const _Example1View();

  @override
  State<_Example1View> createState() => _Example1ViewState();
}

class _Example1ViewState extends State<_Example1View> {
  final _viewController = LiquidGlassViewController();
  final _lensController = LiquidGlassController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Example 1')),
      body: LiquidGlassView(
        controller: _viewController,
        backgroundWidget: Image.network(
          "https://raw.githubusercontent.com/AhmeedGamil/liquid_glass_easy_assets/refs/heads/main/flower.jpg",
          fit: BoxFit.fitWidth,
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
            position: const LiquidGlassAlignPosition(
              alignment: Alignment.center,
            ),
            width: 100,
            height: 100,
            magnification: 1,
            enableInnerRadiusTransparent: false,
            diagonalFlip: 0,
            distortion: 0.1125,
            distortionWidth: 50,
            chromaticAberration: 0.002,
            draggable: true,
            outOfBoundaries: true,
            blur: LiquidGlassBlur(sigmaX: 0.75, sigmaY: 0.75),
            shape: RoundedRectangleShape(
              cornerRadius: 50,
              borderWidth: 1,
              borderSoftness: 2.5,
              lightIntensity: 1.5,
              lightDirection: 39.0,
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(50),
                child: SizedBox(
                  height: 50,
                  width: 50,
                  child: Icon(color: Colors.white, Icons.pause, size: 36),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
