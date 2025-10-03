import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_cube/flutter_cube.dart';

class AnimationService {
  static Widget getAnimation(String input) {
    input = input.toLowerCase();

    if (input.contains("happy")) {
      return Lottie.asset("assets/animations/happy.json");
    } else if (input.contains("sad")) {
      return Lottie.asset("assets/animations/sad.json");
    } else if (input.contains("3d bird")) {
      return Cube(
        onSceneCreated: (scene) {
          scene.world.add(Object(fileName: 'assets/models/bird.obj'));
        },
      );
    }
    return const Text("⚡ No animation available for this text");
  }
}
