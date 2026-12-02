import 'dart:async';

class EventBus {
  static final EventBus _instance = EventBus._internal();
  factory EventBus() => _instance;

  EventBus._internal();

  final StreamController<dynamic> _streamController = StreamController.broadcast();

  Stream<dynamic> get onEvent => _streamController.stream;

  void emit(dynamic event) {
    _streamController.sink.add(event);
  }

  void dispose() {
    _streamController.close();
  }
}