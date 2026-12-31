import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

typedef SongMatch = ({String title, String artist, String? id});

enum FinderFailure { unavailable, limited, network }

class SongFinder {
  final http.Client client;
  final String endpoint;
  SongFinder(
    this.client, {
    this.endpoint = const String.fromEnvironment(
      'SONG_FINDER_URL',
      defaultValue:
          'https://flutify-finder.zuvsd5d9xm2yu2sa1ppo8pmf-qndij6p.workers.dev',
    ),
  });

  bool get configured {
    final uri = Uri.tryParse(endpoint);
    return uri != null &&
        uri.scheme == 'https' &&
        uri.host.isNotEmpty &&
        uri.userInfo.isEmpty;
  }

  // Avoid microphone access if the proxy is not ready. No ACRCloud quota is
  // consumed by this check.
  Future<void> checkReady() async {
    if (!configured) throw FinderFailure.unavailable;
    final response = await client
        .get(Uri.parse(endpoint).resolve('/health'))
        .timeout(const Duration(seconds: 6));
    if (response.statusCode == 503) throw FinderFailure.unavailable;
    if (response.statusCode != 200) throw FinderFailure.network;
  }

  Future<List<SongMatch>> find({required Uint8List clip}) async {
    if (!configured) throw FinderFailure.unavailable;
    final base = Uri.parse(endpoint);
    final request = http.Request('POST', base.resolve('/listen'))
      ..followRedirects = false
      ..headers['Content-Type'] = 'audio/wav'
      ..bodyBytes = clip;
    final response = await client
        .send(request)
        .then(http.Response.fromStream)
        .timeout(const Duration(seconds: 20));
    if (response.statusCode == 429) throw FinderFailure.limited;
    if (response.statusCode == 503) throw FinderFailure.unavailable;
    if (response.statusCode != 200) throw FinderFailure.network;
    final payload = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
    final matches = <SongMatch>[];
    for (final row in (payload['matches'] as List).take(6)) {
      if (row is! Map || row['title'] is! String || row['artist'] is! String) {
        continue;
      }
      final id = row['id'];
      matches.add((
        title: row['title'] as String,
        artist: row['artist'] as String,
        id: id is String && RegExp(r'^[a-zA-Z0-9]{22}$').hasMatch(id)
            ? id
            : null,
      ));
    }
    return matches;
  }
}

String normalizeLyricQuery(String input) => input
    .toLowerCase()
    .replaceAll('ي', 'ی')
    .replaceAll('ك', 'ک')
    .replaceAll(RegExp(r'[ً-ٟـ]'), '')
    .replaceAll(RegExp(r'[\s‌،؟!,.]+'), ' ')
    .trim();
