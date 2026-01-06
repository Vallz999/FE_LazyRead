// web_helper_web.dart
import 'dart:ui_web' as ui;
import 'dart:html' as html;

void registerWebViewWeb(String viewId, String url) {
  // ignore: undefined_prefixed_name
  ui.platformViewRegistry.registerViewFactory(
    viewId,
    (int viewId) => html.IFrameElement()
      ..src = url
      ..style.border = 'none'
      ..style.width = '100%'
      ..style.height = '100%'
      ..setAttribute("type", "application/pdf"),
  );
}