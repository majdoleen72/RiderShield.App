import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:glbview/glbview.dart';

import 'helmet_web_stub.dart' if (dart.library.js_interop) 'helmet_web.dart';

/// Shows the 3D helmet. On Android/iOS it uses GlbView (native renderer).
/// GlbView has no web renderer, so in the browser the same .glb file is shown
/// with Google's <model-viewer> web component instead.
class HelmetModel extends StatelessWidget {
  const HelmetModel({
    super.key,
    required this.asset,
    required this.width,
    required this.height,
    this.autoRotateDegreesPerSecond = 18,
    this.initialYaw = 32,
    this.initialPitch = 10,
    this.initialDistance = 2.4,
    this.placeholder,
    this.errorBuilder,
  });

  final String asset;
  final double width;
  final double height;
  final double autoRotateDegreesPerSecond;
  final double initialYaw;
  final double initialPitch;
  final double initialDistance;
  final Widget? placeholder;
  final Widget Function(BuildContext, Object)? errorBuilder;

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return SizedBox(
        width: width,
        height: height,
        child: webHelmetView(
          asset: asset,
          yaw: initialYaw,
          pitch: initialPitch,
          degreesPerSecond: autoRotateDegreesPerSecond,
        ),
      );
    }
    return GlbView.asset(
      asset,
      width: width,
      height: height,
      autoRotate: true,
      autoRotateDegreesPerSecond: autoRotateDegreesPerSecond,
      gestures: GlbGesture.orbit,
      initialYaw: initialYaw,
      initialPitch: initialPitch,
      initialDistance: initialDistance,
      glossy: true,
      placeholder: placeholder,
      errorBuilder: errorBuilder,
    );
  }
}
