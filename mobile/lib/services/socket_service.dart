import 'package:socket_io_client/socket_io_client.dart' as io;
class SocketService {
  final socket=io.io('http://10.0.2.2:4000',io.OptionBuilder().setTransports(['websocket']).disableAutoConnect().build());
  void connect(){socket.connect();}
  void dispose(){socket.dispose();}
}
