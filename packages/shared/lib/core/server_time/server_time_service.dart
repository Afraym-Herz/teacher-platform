import 'server_clock.dart';

/// Default [ServerClock] keeping the offset between server and device clocks.
class ServerTimeService implements ServerClock {
  ServerTimeService({DateTime Function()? deviceClock})
      : _deviceClock = deviceClock ?? DateTime.now;

  final DateTime Function() _deviceClock;
  Duration _offset = Duration.zero;

  @override
  Duration get offset => _offset;

  @override
  DateTime now() => _deviceClock().toUtc().add(_offset);

  @override
  void syncWithServerTime(DateTime serverTime) {
    _offset = serverTime.toUtc().difference(_deviceClock().toUtc());
  }
}

