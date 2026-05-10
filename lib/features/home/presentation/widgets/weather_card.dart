import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:jalkrishi_ai/core/theme/image.dart';

enum WeatherType { sunny, cloudy, rainy, thunder }

class WeatherFieldCard extends StatefulWidget {
  final String fieldName;
  final int temperature;
  final int rainChance;
  final WeatherType weatherType;

  const WeatherFieldCard({
    super.key,
    this.fieldName = "WEST FIELD",
    this.temperature = 28,
    this.rainChance = 15,
    this.weatherType = WeatherType.rainy,
  });

  @override
  State<WeatherFieldCard> createState() => _WeatherFieldCardState();
}

class _WeatherFieldCardState extends State<WeatherFieldCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late WeatherType _currentWeather;

  @override
  void initState() {
    super.initState();

    _currentWeather = widget.weatherType;

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _changeWeatherMode() {
    setState(() {
      switch (_currentWeather) {
        case WeatherType.rainy:
          _currentWeather = WeatherType.sunny;
          break;

        case WeatherType.sunny:
          _currentWeather = WeatherType.cloudy;
          break;

        case WeatherType.cloudy:
          _currentWeather = WeatherType.thunder;
          break;

        case WeatherType.thunder:
          _currentWeather = WeatherType.rainy;
          break;
      }
    });
  }

  Color get backgroundColor {
    switch (_currentWeather) {
      case WeatherType.sunny:
        return const Color(0xFFFFC94A);

      case WeatherType.cloudy:
        return const Color(0xFF93C5E9);

      case WeatherType.thunder:
        return const Color(0xFF6A7688);

      case WeatherType.rainy:
      default:
        return const Color(0xFF51B2FE);
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return GestureDetector(
      onTap: _changeWeatherMode,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 220),
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(48),
        ),
        child: ClipRRect(
          child: Stack(
            children: [
              /// Background Circle
              Positioned(
                right: -50,
                bottom: -40,
                child: Container(
                  width: 190,
                  height: 190,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.05),
                  ),
                ),
              ),

              /// Floating Shapes
              Positioned(right: 14, top: 76, child: _floatingShape()),

              Positioned(right: 80, bottom: 8, child: _floatingShape()),

              /// Content
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// LEFT CONTENT
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// LOCATION
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              size: 20,
                              color: const Color(0xFF00436A).withOpacity(0.8),
                            ),

                            const SizedBox(width: 8),

                            Flexible(
                              child: Text(
                                widget.fieldName,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Color(0xFF00436A),
                                  fontSize: 16,
                                  letterSpacing: 3,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),

                        /// TEMP
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            '${widget.temperature}°C',
                            style: const TextStyle(
                              color: Color(0xFF00436A),
                              fontSize: 84,
                              height: 1,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),

                        const SizedBox(height: 18),

                        /// RAIN CHANCE
                        Text(
                          'Chance of Rain:${widget.rainChance}%',
                          style: const TextStyle(
                            color: Color(0xCC00436A),
                            fontSize: 17,
                            height: 1.4,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 4),
                      ],
                    ),
                  ),

                  const SizedBox(width: 12),

                  /// RIGHT WEATHER ICON
                  SizedBox(
                    width: width * 0.28,
                    height: 150,
                    child: AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        return _buildAnimatedWeather();
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// =========================
  /// WEATHER TYPES
  /// =========================

  Widget _buildAnimatedWeather() {
    switch (_currentWeather) {
      case WeatherType.sunny:
        return _buildSunnyAnimation();

      case WeatherType.cloudy:
        return _buildCloudyAnimation();

      case WeatherType.thunder:
        return _buildThunderAnimation();

      case WeatherType.rainy:
      default:
        return _buildRainAnimation();
    }
  }

  /// RAIN
  Widget _buildRainAnimation() {
    return Stack(
      alignment: Alignment.center,
      children: [
        /// SUN SVG BEHIND CLOUD
        /// SUN SVG BEHIND CLOUD
        Positioned(
          bottom: -18,
          right: 0,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform.rotate(
                angle: 0,
                child: SvgPicture.asset(
                  AppImages.sunny,
                  width: 60,
                  height: 60,

                  /// Light Grey Color
                  colorFilter: ColorFilter.mode(
                    Colors.grey.withOpacity(0.3),
                    BlendMode.srcIn,
                  ),
                ),
              );
            },
          ),
        ),

        /// CLOUD
        Transform.translate(
          offset: Offset(sin(_controller.value * 2 * pi) * 4, 0),
          child: const Icon(
            Icons.cloud_rounded,
            size: 110,
            color: Color(0xFF00436A),
          ),
        ),

        /// RAIN DROPS TO BOTTOM
        ...List.generate(5, (index) {
          final progress = (_controller.value + index * 0.18) % 1;

          return Positioned(
            top: 78 + (progress * 75),
            left: 38 + (index * 18),
            child: Opacity(
              opacity: 1 - progress,
              child: Container(
                width: 10,
                height: 16,
                decoration: BoxDecoration(
                  color: const Color(0xFF00436A),
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }

  /// SUNNY
  Widget _buildSunnyAnimation() {
    return Center(
      child: Transform.rotate(
        // angle: _controller.value * 2 * pi,
        angle: 0,
        child: SvgPicture.asset(AppImages.sunny, width: 100, height: 100),
      ),
    );
  }

  /// CLOUDY
  Widget _buildCloudyAnimation() {
    return Transform.translate(
      offset: Offset(sin(_controller.value * 2 * pi) * 8, 0),
      child: const Center(
        child: Icon(Icons.cloud_rounded, size: 120, color: Color(0xFFF2F7FF)),
      ),
    );
  }

  /// THUNDER
  Widget _buildThunderAnimation() {
    return Stack(
      alignment: Alignment.center,
      children: [
        const Icon(Icons.cloud_rounded, size: 120, color: Color(0xFF102A43)),

        Opacity(
          opacity: sin(_controller.value * pi).abs(),
          child: const Icon(Icons.bolt_rounded, size: 72, color: Colors.yellow),
        ),
      ],
    );
  }

  Widget _floatingShape() {
    return Transform.rotate(
      angle: pi / 4,
      child: Container(
        width: 16,
        height: 16,
        color: Colors.white.withOpacity(0.08),
      ),
    );
  }
}
