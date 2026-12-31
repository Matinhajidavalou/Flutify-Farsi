import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../l10n/l10n.dart';
import '../../../models/track.dart';
import '../../../providers/connect_provider.dart';
import '../../../providers/playback_provider.dart';
import '../../widgets/connect/remote_transport_controls.dart';
import '../../widgets/player_controls.dart';

/// Deliberately avoid position subscriptions, artwork, or a screen wake lock.
class DrivingScreen extends StatelessWidget {
  const DrivingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final remote = context.select<ConnectProvider?, bool>(
      (c) => c?.remoteInControl ?? false,
    );
    final track = remote
        ? context.select<ConnectProvider?, SpotifyTrack?>(
            (c) => c?.displayTrack,
          )
        : context.select<PlaybackProvider, SpotifyTrack?>(
            (p) => p.currentTrack,
          );
    final l = context.l10n;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(l.driveMode),
        leading: const CloseButton(),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, box) {
            final size = math.min(
              128.0,
              math.min(box.maxWidth * .35, box.maxHeight * .5),
            );
            final rtl = Directionality.of(context) == TextDirection.rtl;
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: SizedBox(
                        width: box.maxWidth - 32,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              track?.name ?? l.playerNothingPlayingTitle,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 34,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              track?.artistNames ?? '',
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 22,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: math.min(44, box.maxHeight * .07)),
                if (remote)
                  RemoteTransportControls(
                    showModes: false,
                    style: RemoteControlsStyle(
                      foreground: Colors.white,
                      playBackground: Colors.white,
                      playForeground: Colors.black,
                      playSize: size,
                      playIconSize: size * .62,
                      skipSize: size * .46,
                      spread: true,
                    ),
                  )
                else
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SkipButton(
                        next: rtl,
                        size: size * .5,
                        constraints: BoxConstraints.tightFor(
                          width: size * .8,
                          height: size * .8,
                        ),
                      ),
                      PlayPauseButton(
                        size: size,
                        iconSize: size * .64,
                        background: const Color(0xff1ed760),
                      ),
                      SkipButton(
                        next: !rtl,
                        size: size * .5,
                        constraints: BoxConstraints.tightFor(
                          width: size * .8,
                          height: size * .8,
                        ),
                      ),
                    ],
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
