import 'dart:async';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/config/utils/enums.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/chat_message_model.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/sumarry_model.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/widgets/ai_message_bubble.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/widgets/chat_input.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/widgets/suggestion_chip.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/widgets/typing_indicator.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/widgets/user_message_bubble.dart';
import 'package:studymate_ai/features/general_widgets/app_bar.dart';
import 'package:studymate_ai/features/services/ai_service/gemini_service.dart';

class AIScreen extends StatefulWidget {
  const AIScreen({super.key, required this.file, this.summary});

  final PlatformFile file;
  final SummaryModel? summary;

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
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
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
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Suggested Questions', style: context.textTheme.s16w600),
          16.verticalSpace,
          Wrap(
            spacing: 12.w,
            runSpacing: 12.h,
            children: [
              SuggestionChip(
                text: 'Explain this simply',
                onTap: () => _sendSuggestion('Explain this simply.'),
              ),
              SuggestionChip(
                text: 'Give examples',
                onTap: () => _sendSuggestion('Give examples.'),
              ),
              SuggestionChip(
                text: 'Likely exam questions',
                onTap: () => _sendSuggestion(
                  'What questions could appear in an exam?',
                ),
              ),
              SuggestionChip(
                text: 'Create mnemonics',
                onTap: () => _sendSuggestion('Create mnemonics.'),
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
        if (message.typing) return const TypingIndicator();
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
    final prompt = _controller.text.trim();
    if (prompt.isEmpty || (_messages.isNotEmpty && _messages.last.typing)) {
      return;
    }

    final history = _messages
        .where((message) => !message.typing)
        .map((message) =>
            '${message.sender == MessageSender.user ? 'Student' : 'StudyMate'}: ${message.message}')
        .toList();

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
          message: '',
          sender: MessageSender.ai,
          time: DateTime.now(),
          typing: true,
        ),
      );
    });
    _controller.clear();

    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
    unawaited(_getAiResponse(prompt, history));
  }

  Future<void> _getAiResponse(String prompt, List<String> history) async {
    String answer;
    try {
      answer = await GeminiService().askAboutNote(
        file: widget.file,
        question: prompt,
        summary: widget.summary,
        conversationHistory: history,
      );
    } catch (error) {
      debugPrint('AI chat failed: $error');
      final errorMessage = error.toString().toLowerCase();
      answer = errorMessage.contains('wi-fi-only')
          ? 'Download on Wi-Fi is enabled. Connect to Wi-Fi or turn off that setting to ask AI.'
          : errorMessage.contains('free_tier') ||
              errorMessage.contains('429') ||
              errorMessage.contains('resource_exhausted') ||
              errorMessage.contains('quota exceeded') ||
              errorMessage.contains('rate limit')
          ? 'Gemini reached its free request limit. Please wait about 20 seconds and try again.'
          : errorMessage.contains('overloaded') ||
                  errorMessage.contains('503')
          ? 'Gemini is busy right now. Please try again shortly.'
          : 'I could not get an answer. Please check your connection and try again.';
    }

    if (!mounted) return;
    setState(() {
      if (_messages.isNotEmpty && _messages.last.typing) {
        _messages.removeLast();
      }
      _messages.add(
        ChatMessageModel(
          message: answer,
          sender: MessageSender.ai,
          time: DateTime.now(),
        ),
      );
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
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
