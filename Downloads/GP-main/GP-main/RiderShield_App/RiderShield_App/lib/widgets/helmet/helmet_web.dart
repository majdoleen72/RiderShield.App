import 'dart:ui_web' as ui_web;

import 'package:flutter/widgets.dart';
import 'package:web/web.dart' as web;

final Set<String> _registered = <String>{};

Widget webHelmetView({
  required String asset,
  required double yaw,
  required double pitch,
  required double degreesPerSecond,
}) {
  final viewType = 'rs-helmet-$asset-$yaw-$pitch';
  if (_registered.add(viewType)) {
    ui_web.platformViewRegistry.registerViewFactory(viewType, (int id) {
      final el = web.document.createElement('model-viewer') as web.HTMLElement;
      el.setAttribute('src', ui_web.assetManager.getAssetUrl(asset));
      el.setAttribute('alt', 'RiderShield helmet 3D model');
      el.setAttribute('auto-rotate', '');
      el.setAttribute('auto-rotate-delay', '0');
      el.setAttribute('rotation-per-second', '${degreesPerSecond}deg');
      el.setAttribute('camera-controls', '');
      el.setAttribute('disable-zoom', '');
      el.setAttribute('interaction-prompt', 'none');
      el.setAttribute('shadow-intensity', '0.6');
      el.setAttribute('exposure', '1.1');
      el.setAttribute('camera-orbit', '${180 + yaw}deg ${90 - pitch}deg auto');
      el.style.width = '100%';
      el.style.height = '100%';
      el.style.backgroundColor = 'transparent';
      el.style.setProperty('--poster-color', 'transparent');
      return el;
    });
  }
  return HtmlElementView(viewType: viewType);
}
