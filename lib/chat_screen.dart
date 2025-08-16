import 'package:flutter/material.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;
import 'package:uuid/uuid.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<types.Message> _messages = [];
  final _user = const types.User(id: 'user-1');
  final _bot = const types.User(id: 'bot-1');

  @override
  void initState() {
    super.initState();
    _addGreetingMessage();
  }

  void _addGreetingMessage() {
    final greeting = types.TextMessage(
      author: _bot,
      createdAt: DateTime.now().millisecondsSinceEpoch,
      id: const Uuid().v4(),
      text: "Hello! How can I help you today?",
    );
    _addMessage(greeting);
  }

  void _addMessage(types.Message message) {
    setState(() {
      _messages.insert(0, message);
    });
  }

  void _handleSendPressed(types.PartialText message) {
    final textMessage = types.TextMessage(
      author: _user,
      createdAt: DateTime.now().millisecondsSinceEpoch,
      id: const Uuid().v4(),
      text: message.text,
    );

    _addMessage(textMessage);

    // Simulate bot reply
    Future.delayed(const Duration(seconds: 1), () {
      final botMessage = types.TextMessage(
        author: _bot,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        id: const Uuid().v4(),
        text: _getBotReply(message.text),
      );
      _addMessage(botMessage);
    });
  }

  String _getBotReply(String userMessage) {
    final lower = userMessage.toLowerCase();
    if (lower.contains('hello')) {
      return 'Hello there! How can I help you today?';
    } else if (lower.contains('how are you')) {
      return 'I’m doing great, thanks for asking! 😊';
    } else {
      return 'I’m just a simple bot. You said: "$userMessage"';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Chat(
          messages: _messages,
          onSendPressed: _handleSendPressed,
          user: _user,
        ),
      ),
    );
  }
}
