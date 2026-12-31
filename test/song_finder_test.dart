import 'dart:typed_data';

import 'package:flutify_app/services/song_finder.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test(
    'missing Worker secret blocks recording before any audio is sent',
    () async {
      final finder = SongFinder(
        MockClient((request) async {
          expect(request.method, 'GET');
          expect(request.url.path, '/health');
          expect(request.bodyBytes, isEmpty);
          return http.Response('', 503);
        }),
      );
      await expectLater(
        finder.checkReady(),
        throwsA(FinderFailure.unavailable),
      );
    },
  );
  test(
    'normalize Persian lyric fragments across spaces, line breaks and letter variants',
    () {
      expect(normalizeLyricQuery(' نمونه‌ي، كوتاه! '), 'نمونه ی کوتاه');
      expect(normalizeLyricQuery('واژه\nدوم'), 'واژه دوم');
    },
  );
  test('recognition keeps the exact Spotify track id', () async {
    final client = MockClient((request) async {
      expect(request.url.path, '/listen');
      expect(request.headers['content-type'], 'audio/wav');
      expect(request.bodyBytes.length, 256044);
      return http.Response(
        '{"matches":[{"artist":"A","title":"B","id":"1234567890123456789012"}]}',
        200,
      );
    });
    final found = await SongFinder(client).find(clip: Uint8List(256044));
    expect(found.single.id, '1234567890123456789012');
  });
  test(
    'reject insecure hosts, unavailable services and quota errors',
    () async {
      final client = MockClient(
        (request) async =>
            http.Response('', request.url.path == '/listen' ? 429 : 503),
      );
      await expectLater(
        SongFinder(
          client,
          endpoint: 'http://example.org',
        ).find(clip: Uint8List(256044)),
        throwsA(FinderFailure.unavailable),
      );
      await expectLater(
        SongFinder(client).find(clip: Uint8List(256044)),
        throwsA(FinderFailure.limited),
      );
      await expectLater(
        SongFinder(client).checkReady(),
        throwsA(FinderFailure.unavailable),
      );
    },
  );
}
