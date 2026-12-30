import 'dart:ui' as ui;

import 'package:flutify_app/l10n/app_locale.dart';
import 'package:flutify_app/ui/screens/auth/widgets/flutify_mark.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'the original wave and Persian lettering retain their colors',
    () async {
      for (final name in ['mark', 'on_dark', 'on_light']) {
        final bytes = await rootBundle.load('assets/brand/farsi/$name.png');
        final codec = await ui.instantiateImageCodec(
          bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes),
        );
        final image = (await codec.getNextFrame()).image;
        final data = (await image.toByteData())!;
        int sample(int x, int y) => data.getUint32(4 * (y * image.width + x));
        final cx = image.width - image.height ~/ 2;
        expect(sample(cx, image.height ~/ 2), 0x101210ff);
        expect(sample(cx, image.height ~/ 10), 0x1ed760ff);
        if (name != 'mark') {
          expect(
            sample(image.width ~/ 2, image.height ~/ 2),
            name == 'on_light' ? 0x101412ff : 0xfffdf5ff,
          );
        }
        image.dispose();
        codec.dispose();
      }
    },
  );

  testWidgets('wordmark follows the Persian sign-in theme', (tester) async {
    for (final brightness in Brightness.values) {
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('fa'),
          supportedLocales: AppLocale.supportedLocales,
          localizationsDelegates: AppLocale.delegates,
          themeAnimationDuration: Duration.zero,
          theme: ThemeData(brightness: brightness),
          home: const Center(child: FlutifyWordmark()),
        ),
      );
      await tester.pumpAndSettle();
      final image = tester.widget<Image>(find.byType(Image));
      final asset = (image.image as ResizeImage).imageProvider as AssetImage;
      expect(asset.assetName, endsWith('on_${brightness.name}.png'));
      expect(image.matchTextDirection, isFalse);
    }
  });
}
