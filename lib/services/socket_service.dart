import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

enum ServerStatus { Online, Offline, Connecting }

class SocketService with ChangeNotifier {
  ServerStatus _serverStatus = ServerStatus.Connecting;
  late IO.Socket _socket;

 ServerStatus get serverStatus => _serverStatus;
 IO.Socket get socket => _socket;

 Function get emit => _socket.emit;

  SocketService() {
    _initConfig();
  }

  void _initConfig() {
    _socket = IO.io(
      'http://192.168.0.168:3000/',
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .enableAutoConnect()
          .build(),
    );
     _socket.connect();
     _socket.onConnect((_) {
      _serverStatus = ServerStatus.Online;
      notifyListeners();
    });

     _socket.onDisconnect((_) {
      _serverStatus = ServerStatus.Offline;
      notifyListeners();
    });

     _socket.on('nuevo-mensaje', (payload) {
      print('nuevo-mensaje $payload');
    });

    _socket.on('emitir-mensaje', (payload) {
      print('nuevo-mensaje $payload');
    });
  }
}
