import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

import '../widgets/weather_widget.dart';
import 'cubit/example_2_cubit.dart';

class Example2Screen extends StatelessWidget {
  const Example2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Example2Cubit(),
      child: const _Example2View(),
    );
  }
}

class _Example2View extends StatefulWidget {
  const _Example2View();

  @override
  State<_Example2View> createState() => _Example2ViewState();
}

class _Example2ViewState extends State<_Example2View> {
  final _viewController = LiquidGlassViewController();
  final _lensController = LiquidGlassController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Example 2')),
      body: LiquidGlassView(
        controller: _viewController,
        backgroundWidget: Image.network(
          "https://raw.githubusercontent.com/AhmeedGamil/liquid_glass_easy_assets/refs/heads/main/rain.jpg",
          fit: BoxFit.fitHeight,
          width: double.infinity,
          height: 300,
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
            width: 240 * 0.8,
            height: 312 * 0.8,
            magnification: 1,
            enableInnerRadiusTransparent: false,
            diagonalFlip: 0,
            distortion: 0.075,
            distortionWidth: 70,
            draggable: true,
            outOfBoundaries: true,
            chromaticAberration: 0.002,
            color: Colors.grey.withAlpha(60),
            blur: LiquidGlassBlur(sigmaX: 0.5, sigmaY: 0.5),
            shape: RoundedRectangleShape(
              cornerRadius: 70 * 0.8,
              borderWidth: 1,
              borderSoftness: 7.5,
              lightIntensity: 1.5 * 0.6,
              oneSideLightIntensity: 0.4,
              lightDirection: 39.0,
            ),
            visibility: true,
            child: const Center(
              child: WeatherWidget(
                cityName: "City",
                description: "Rainy",
                temperature: 23.4,
                minTemp: 22.0,
                maxTemp: 30.5,
                humidity: 58,
                windSpeed: 14.3,
                weatherIcon: Icons.water_drop_rounded,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
