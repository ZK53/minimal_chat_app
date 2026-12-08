import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:minimal_chat_app/components/chat_bubble.dart';
import 'package:minimal_chat_app/components/my_textfield.dart';
import 'package:minimal_chat_app/services/auth/auth_service.dart';
import 'package:minimal_chat_app/services/chat/chat_service.dart';

class ChatPage extends StatelessWidget {
  final String recieverEmail;
  final String recieverID;
  ChatPage({super.key, required this.recieverEmail, required this.recieverID});

  final TextEditingController _messageController = TextEditingController();

  final AuthService _authService = AuthService();
  final ChatService _chatService = ChatService();

  Future<void> _sendMessage() async {
    if (_messageController.text.isNotEmpty) {
      await _chatService.sendMessage(recieverID, _messageController.text);

      _messageController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(recieverEmail),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.grey,
      ),

      body: Column(
        children: [
          // display messages
          Expanded(child: _buildMessageList()),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
            child: _buildUserInput(context),
          ),
          // user input
        ],
      ),
    );
  }

  Widget _buildMessageList() {
    String senderID = _authService.getCurrentUser()!.uid;
    return StreamBuilder<QuerySnapshot<Object?>>(
      stream: _chatService.getMessages(senderID, recieverID),
      builder: (context, snapshot) {
        // error
        if (snapshot.hasError) {
          return Center(child: Text("Error"));
        }

        // loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: Text("Loading..."));
        }

        final messages = snapshot.data?.docs ?? const [];

        if (messages.isEmpty) {
          return Center(child: Text("No messages yet"));
        }

        // The list is reversed so the newest message (last in the ascending
        // query) sits at the bottom and is visible when the page opens.
        return ListView.builder(
          reverse: true,
          itemCount: messages.length,
          itemBuilder: (context, index) {
            final doc = messages[messages.length - 1 - index];
            return _buildMessageItem(doc);
          },
        );
      },
    );
  }

  Widget _buildMessageItem(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

    // checking if sender is current user
    bool isCurrentUser = data['senderID'] == _authService.getCurrentUser()!.uid;

    return ChatBubble(message: data['message'], isCurrentUser: isCurrentUser);
  }

  Widget _buildUserInput(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: MyTextfield(
            hintText: 'Message...',
            obsecureText: false,
            controller: _messageController,
          ),
        ),
        IconButton(
          onPressed: _sendMessage,
          icon: Icon(Icons.arrow_upward),
          style: IconButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(12),
            ),
            padding: EdgeInsets.all(15),
            foregroundColor: Theme.of(context).colorScheme.tertiary,
            backgroundColor: Theme.of(context).colorScheme.primary,
          ),
        ),
      ],
    );
  }
}
