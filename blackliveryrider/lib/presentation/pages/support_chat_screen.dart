import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class ChatMessage {
  final String text;
  final bool isFromSupport;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isFromSupport,
    required this.timestamp,
  });
}

class SupportChatScreen extends StatefulWidget {
  const SupportChatScreen({super.key});

  @override
  State<SupportChatScreen> createState() => _SupportChatScreenState();
}

class _SupportChatScreenState extends State<SupportChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<ChatMessage> _messages = [
    ChatMessage(
      text:
          'Thanks for contacting us. To help us get started, please summarize your issue below and we\'ll connect you to a customer support representative.',
      isFromSupport: true,
      timestamp: DateTime(2024, 7, 25, 5, 35),
    ),
    ChatMessage(
      text: 'Hello!\nI forgot a item in the car...',
      isFromSupport: false,
      timestamp: DateTime(2024, 7, 25, 5, 37),
    ),
  ];

  String _formatTime(DateTime time) {
    final hour = time.hour;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$displayHour:$minute$period';
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${months[date.month - 1]}, Jul ${date.day}, ${_formatTime(date)}';
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(
        text: _messageController.text.trim(),
        isFromSupport: false,
        timestamp: DateTime.now(),
      ));
      _messageController.clear();
    });

    // Simulate auto-reply after a delay
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _messages.add(ChatMessage(
            text:
                'Thank you for your message. A support representative will respond shortly.',
            isFromSupport: true,
            timestamp: DateTime.now(),
          ));
        });
      }
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPri,
      appBar: AppBar(
        backgroundColor: AppColors.bgPri,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.inputBg,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.inputBorder),
            ),
            child: const Icon(
              Icons.chevron_left,
              color: Colors.white,
            ),
          ),
        ),
        title: Text(
          'Help & Support',
          style: AppTextStyles.heading3.copyWith(fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Messages List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                final showTimestamp = index == 0 ||
                    _messages[index - 1].timestamp.day != message.timestamp.day;

                return Column(
                  children: [
                    if (showTimestamp) ...[
                      const SizedBox(height: 8),
                      Text(
                        'Mon, Jul 25, ${_formatTime(message.timestamp)}',
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.txtInactive,
                          fontSize: 11,
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                    _buildMessageBubble(message),
                    const SizedBox(height: 12),
                  ],
                );
              },
            ),
          ),

          // Message Input
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.bgPri,
              border: Border(
                top: BorderSide(color: AppColors.inputBorder),
              ),
            ),
            child: SafeArea(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.inputBg,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: AppColors.inputBorder),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.attach_file,
                      color: AppColors.txtInactive,
                      size: 22,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        style: AppTextStyles.body.copyWith(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Write a message',
                          hintStyle: AppTextStyles.body.copyWith(
                            color: AppColors.txtInactive,
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onSubmitted: (_) => _sendMessage(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: _sendMessage,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        child: Icon(
                          Icons.send,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage message) {
    return Align(
      alignment:
          message.isFromSupport ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: message.isFromSupport
              ? AppColors.inputBg
              : AppColors.yellow90.withOpacity(0.9),
          borderRadius: BorderRadius.circular(16),
          border: message.isFromSupport
              ? Border.all(color: AppColors.inputBorder)
              : null,
        ),
        child: Text(
          message.text,
          style: AppTextStyles.body.copyWith(
            color: message.isFromSupport ? Colors.white : AppColors.bgPri,
            fontSize: 13,
            height: 1.4,
          ),
        ),
      ),
    );
  }
}
