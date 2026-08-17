// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use, avoid_print

import 'dart:js' as js;

class PixelTracker {
  static void fireEvent(String eventName) {
    try {
      // Fires Meta/Facebook Pixel
      js.context.callMethod('fbq', ['track', eventName]);
      
      // Fires TikTok Pixel
      js.context.callMethod('ttq', ['track', eventName]);
      
      print("Pixel Fired: $eventName");
    } catch (e) {
      print("Pixel error: $e");
    }
  }
}