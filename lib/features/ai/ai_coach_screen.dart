import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/ai/ai_coach_bloc.dart';
import '../../core/constants/app_colors.dart';
import '../navigation/main_nav_scaffold.dart';

class AiCoachScreen extends StatelessWidget {
  const AiCoachScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final messageController = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.slateText),
          onPressed: () {
            MainNavScaffold.of(context)?.setIndex(0);
          },
        ),
        title: const Text(
          'FORMA AI COACH',
          style: TextStyle(
            color: AppColors.slateText,
            fontWeight: FontWeight.w900,
            fontSize: 16,
            letterSpacing: 0.5,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<AiCoachBloc, AiCoachState>(
              builder: (context, state) {
                return ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: state.messages.length + (state.isTyping ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == state.messages.length) {
                      return _buildTypingIndicator();
                    }
                    final message = state.messages[index];
                    return _buildMessage(message.text, message.isUser);
                  },
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, -10)),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: messageController,
                    onSubmitted: (text) {
                      if (text.isNotEmpty) {
                        context.read<AiCoachBloc>().add(SendMessageRequested(text));
                        messageController.clear();
                      }
                    },
                    decoration: InputDecoration(
                      hintText: 'Talk to your coach...',
                      fillColor: AppColors.surfaceContainer.withOpacity(0.5),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: () {
                    if (messageController.text.isNotEmpty) {
                      context.read<AiCoachBloc>().add(SendMessageRequested(messageController.text));
                      messageController.clear();
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      color: AppColors.primaryBlue,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.send, color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainer.withOpacity(0.5),
          borderRadius: const BorderRadius.all(Radius.circular(16)),
        ),
        child: const Text('Coach is thinking...', style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: AppColors.secondaryText)),
      ),
    );
  }

  Widget _buildMessage(String text, bool isUser) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(16),
        constraints: const BoxConstraints(maxWidth: 280),
        decoration: BoxDecoration(
          color: isUser ? AppColors.primaryBlue : AppColors.surfaceContainer.withOpacity(0.5),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(20),
            topRight: const Radius.circular(20),
            bottomLeft: Radius.circular(isUser ? 20 : 4),
            bottomRight: Radius.circular(isUser ? 4 : 20),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isUser ? Colors.white : AppColors.slateText,
            fontSize: 15,
            fontWeight: isUser ? FontWeight.w500 : FontWeight.normal,
            height: 1.4,
          ),
        ),
      ),
    );
  }
}
