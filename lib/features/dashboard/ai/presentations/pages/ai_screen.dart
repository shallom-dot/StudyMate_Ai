import 'package:flutter/material.dart';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/config/utils/enums.dart';

import 'package:studymate_ai/features/dashboard/ai/presentations/models/chat_message_model.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/widgets/ai_message_bubble.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/widgets/chat_input.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/widgets/suggestion_chip.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/widgets/typing_indicator.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/widgets/user_message_bubble.dart';
import 'package:studymate_ai/features/general_widgets/app_bar.dart';

class AIScreen extends StatefulWidget {
  const AIScreen({super.key, required this.file});

  final PlatformFile file;

  @override
  State<AIScreen> createState() => _AIScreenState();
}

class _AIScreenState extends State<AIScreen> {
  final List<ChatMessageModel> _messages = [];

  final TextEditingController _controller = TextEditingController();

  final ScrollController _scrollController = ScrollController();

  bool get hasMessages => _messages.isNotEmpty;

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppCustomAppBar(title: widget.file.name.split('.').first),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: hasMessages ? _buildConversation() : _buildEmptyState(),
            ),

            ChatInput(controller: _controller, onSend: _sendMessage),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Suggested Questions", style: context.textTheme.s16w600),
          16.verticalSpace,
          Wrap(
            spacing: 12.w,
            runSpacing: 12.h,
            children: [
              SuggestionChip(
                text: "Explain this simply",
                onTap: () => _sendSuggestion("Explain this simply."),
              ),
              SuggestionChip(
                text: "Give examples",
                onTap: () => _sendSuggestion("Give examples."),
              ),
              SuggestionChip(
                text: "Likely exam questions",
                onTap: () =>
                    _sendSuggestion("What questions could appear in an exam?"),
              ),
              SuggestionChip(
                text: "Create mnemonics",
                onTap: () => _sendSuggestion("Create mnemonics."),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildConversation() {
    return ListView.builder(
      controller: _scrollController,
      padding: EdgeInsets.all(20.w),
      itemCount: _messages.length,
      itemBuilder: (_, index) {
        final message = _messages[index];

        if (message.typing) {
          return const TypingIndicator();
        }

        if (message.sender == MessageSender.user) {
          return UserMessageBubble(message: message.message);
        }

        return AiMessageBubble(message: message.message);
      },
    );
  }

  void _sendSuggestion(String text) {
    _controller.text = text;
    _sendMessage();
  }

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;

    final prompt = _controller.text.trim();

    setState(() {
      _messages.add(
        ChatMessageModel(
          message: prompt,
          sender: MessageSender.user,
          time: DateTime.now(),
        ),
      );

      _messages.add(
        ChatMessageModel(
          message: "",
          sender: MessageSender.ai,
          time: DateTime.now(),
          typing: true,
        ),
      );
    });

    _controller.clear();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToBottom();
    });

    _fakeResponse(prompt);
  }

  Future<void> _fakeResponse(String prompt) async {
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    setState(() {
      _messages.removeLast();

      _messages.add(
        ChatMessageModel(
          message: _generateFakeReply(prompt),
          sender: MessageSender.ai,
          time: DateTime.now(),
        ),
      );
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToBottom();
    });
  }

  String _generateFakeReply(String prompt) {
    final text = prompt.toLowerCase();

    if (text.contains("stack")) {
      return "A stack is a linear data structure that follows the Last-In First-Out (LIFO) principle. Think of a stack of plates—you remove the top plate first.";
    }

    if (text.contains("queue")) {
      return "A queue follows the First-In First-Out (FIFO) principle, just like people waiting in a line.";
    }

    if (text.contains("tree")) {
      return "A tree is a hierarchical data structure made up of nodes connected by edges. It is commonly used for searching and organizing data.";
    }

    if (text.contains("example")) {
      return "A real-life example is a browser's Back button, which uses a stack to remember previously visited pages.";
    }

    return "Based on your lecture note, this concept focuses on organizing data efficiently so that operations like searching, inserting, and deleting become faster.";
  }

  void _scrollToBottom() {
    if (!_scrollController.hasClients) return;

    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent + 120,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }
}
