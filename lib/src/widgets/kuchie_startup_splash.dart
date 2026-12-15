import 'dart:async';

import 'package:flutter/widgets.dart';

import '../utils/theme/launch_colors.dart';

const _assetFolder = 'assets/kuchie/splash';
const _launchArtwork = ExactAssetImage('$_assetFolder/cheddar-launch.jpg');

/// Keep the native launch screen visible until Flutter has the matching artwork.
void prepareKuchieStartupFrame(WidgetsBinding binding) {
  binding.deferFirstFrame();
  final stream = _launchArtwork.resolve(ImageConfiguration.empty);
  late final Timer timeout;
  late final ImageStreamListener listener;
  var released = false;

  void release() {
    if (released) return;
    released = true;
    timeout.cancel();
    stream.removeListener(listener);
    binding.allowFirstFrame();
  }

  timeout = Timer(const Duration(milliseconds: 250), release);
  listener = ImageStreamListener((image, _) {
    image.dispose();
    release();
  }, onError: (_, _) => release());
  stream.addListener(listener);
}

/// Mount once per cold launch. Set [ready] when [child] can be shown.
class KuchieStartupSplash extends StatefulWidget {
  const KuchieStartupSplash({
    super.key,
    required this.ready,
    required this.child,
    this.reduceMotion = false,
    this.loadingLabel = 'Loading Cheddar',
  }) : assert(!ready || child != null);

  final bool ready;
  final Widget? child;
  final bool reduceMotion;
  final String loadingLabel;

  @override
  State<KuchieStartupSplash> createState() => _KuchieStartupSplashState();
}

enum _Phase { loading, fading, done }

class _KuchieStartupSplashState extends State<KuchieStartupSplash> {
  static const _background = kLaunchScreenBackground;
  static const _handoffLength = Duration(milliseconds: 160);

  late _Phase _phase;
  bool _systemReducesMotion = false;

  bool get _reduceMotion => widget.reduceMotion || _systemReducesMotion;

  @override
  void initState() {
    super.initState();
    _phase = widget.ready ? _Phase.done : _Phase.loading;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _systemReducesMotion = MediaQuery.disableAnimationsOf(context);
    _skipMotionIfNeeded();
  }

  @override
  void didUpdateWidget(KuchieStartupSplash oldWidget) {
    super.didUpdateWidget(oldWidget);
    _skipMotionIfNeeded();
    if (_phase != _Phase.loading || !widget.ready) return;

    if (_reduceMotion) {
      setState(() => _phase = _Phase.done);
    } else {
      setState(() => _phase = _Phase.fading);
    }
  }

  void _skipMotionIfNeeded() {
    if (_reduceMotion && widget.ready) {
      _phase = _Phase.done;
    }
  }

  void _completeHandoff() {
    if (_phase == _Phase.fading) {
      setState(() => _phase = _Phase.done);
    }
  }

  @override
  Widget build(BuildContext context) {
    final child = widget.child;
    final done = _phase == _Phase.done;

    return Stack(
      fit: StackFit.expand,
      children: [
        if (child != null)
          Positioned.fill(
            key: const ValueKey('application'),
            child: ExcludeSemantics(
              excluding: !done,
              child: ExcludeFocus(
                excluding: !done,
                child: IgnorePointer(ignoring: !done, child: child),
              ),
            ),
          ),
        if (!done)
          Positioned.fill(
            key: const ValueKey('startup-splash'),
            child: AnimatedOpacity(
              opacity: _phase == _Phase.fading ? 0 : 1,
              duration: _handoffLength,
              onEnd: _completeHandoff,
              child: ColoredBox(
                color: _background,
                child: Semantics(
                  label: widget.loadingLabel,
                  liveRegion: true,
                  textDirection: TextDirection.ltr,
                  child: Image(
                    image: _launchArtwork,
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                    excludeFromSemantics: true,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
