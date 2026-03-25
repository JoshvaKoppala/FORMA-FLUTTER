import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

// Models
class ChatMessage extends Equatable {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  const ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });

  @override
  List<Object> get props => [text, isUser, timestamp];
}

// Events
abstract class AiCoachEvent extends Equatable {
  const AiCoachEvent();
  @override
  List<Object> get props => [];
}

class SendMessageRequested extends AiCoachEvent {
  final String text;
  const SendMessageRequested(this.text);
  @override
  List<Object> get props => [text];
}

// States
class AiCoachState extends Equatable {
  final List<ChatMessage> messages;
  final bool isTyping;

  const AiCoachState({
    this.messages = const [],
    this.isTyping = false,
  });

  AiCoachState copyWith({
    List<ChatMessage>? messages,
    bool? isTyping,
  }) {
    return AiCoachState(
      messages: messages ?? this.messages,
      isTyping: isTyping ?? this.isTyping,
    );
  }

  @override
  List<Object> get props => [messages, isTyping];
}

// Bloc
class AiCoachBloc extends Bloc<AiCoachEvent, AiCoachState> {
  AiCoachBloc() : super(const AiCoachState()) {
    on<SendMessageRequested>(_onSendMessage);
    
    // Initial welcome message
    _addInitialMessage();
  }

  void _addInitialMessage() {
    final initialMessages = [
      ChatMessage(
        text: 'Hello! I am your FORMA AI coach. How can I help you reach your goals today?',
        isUser: false,
        timestamp: DateTime.now(),
      ),
      ChatMessage(
        text: 'I noticed you have been hitting your protein targets consistently this week. Great job!',
        isUser: false,
        timestamp: DateTime.now().add(const Duration(seconds: 1)),
      ),
    ];
    emit(state.copyWith(messages: initialMessages));
  }

  Future<void> _onSendMessage(SendMessageRequested event, Emitter<AiCoachState> emit) async {
    if (event.text.trim().isEmpty) return;

    final userMessage = ChatMessage(
      text: event.text,
      isUser: true,
      timestamp: DateTime.now(),
    );

    final updatedMessages = List<ChatMessage>.from(state.messages)..add(userMessage);
    emit(state.copyWith(messages: updatedMessages, isTyping: true));

    // Simple mock response logic
    await Future.delayed(const Duration(seconds: 1));

    String responseText = "That's interesting! Tell me more about your nutrition and how you are feeling today.";
    
    if (event.text.toLowerCase().contains('protein')) {
      responseText = "A high-protein lunch suggestion: Grilled Chicken Quinoa Bowl. It has roughly 35g of protein and is rich in fiber.";
    } else if (event.text.toLowerCase().contains('workout') || event.text.toLowerCase().contains('lift')) {
      responseText = "Consistency is key! Make sure you are focusing on progressive overload in your next LIFT session.";
    }

    final botMessage = ChatMessage(
      text: responseText,
      isUser: false,
      timestamp: DateTime.now(),
    );

    final finalMessages = List<ChatMessage>.from(state.messages)..add(botMessage);
    emit(state.copyWith(messages: finalMessages, isTyping: false));
  }
}
