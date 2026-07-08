import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/core/errors/failures.dart';
import 'package:mobile/features/ai_advisor/data/models/ai_message_model.dart';
import 'package:mobile/features/ai_advisor/data/models/create_transaction_from_ai_request_model.dart';
import 'package:mobile/features/ai_advisor/data/repositories/ai_repository_impl.dart';
import 'package:mobile/features/ai_advisor/domain/repositories/ai_repository.dart';
import 'package:mobile/features/ai_advisor/presentation/state/ai_advisor_state.dart';
import 'package:mobile/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:mobile/features/transactions/presentation/providers/transactions_provider.dart';

class AiAdvisorController extends StateNotifier<AiAdvisorState> {
  AiAdvisorController(this._repository) : super(AiAdvisorState.initial()) {
    _bootstrapGreeting();
  }

  final AiRepository _repository;

  void _bootstrapGreeting() {
    state = state.copyWith(
      messages: const [
        AiMessageModel(
          role: 'assistant',
          content:
              "Halo! Aku FinAI Advisor. Ceritakan transaksi kamu, misalnya: 'Aku habis beli makan 45000 di warteg tadi siang'.",
          timeLabel: '09:41',
        ),
      ],
    );
  }

  Future<void> sendMessage(String message) async {
    if (message.trim().isEmpty || state.isSending) {
      return;
    }

    final userMessage = AiMessageModel(
      role: 'user',
      content: message.trim(),
      timeLabel: _timeLabel(DateTime.now()),
    );

    state = state.copyWith(
      messages: [...state.messages, userMessage],
      isSending: true,
      clearMessage: true,
    );

    try {
      final response = await _repository.sendMessage(
        message.trim(),
        chatId: state.chatId,
      );

      final assistantMessage = AiMessageModel(
        role: 'assistant',
        content: response.assistantMessage,
        timeLabel: _timeLabel(DateTime.now()),
      );

      state = state.copyWith(
        messages: [...state.messages, assistantMessage],
        chatId: response.chatId,
        currentDraft: response.transactionDraft,
        isSending: false,
        clearMessage: true,
      );
    } on AppFailure catch (error) {
      state = state.copyWith(isSending: false, message: error.message);
    } catch (error) {
      state = state.copyWith(isSending: false, message: error.toString());
    }
  }

  Future<bool> saveDraftTransaction() async {
    final draft = state.currentDraft;
    if (draft == null) {
      return false;
    }

    try {
      await _repository.saveDraftTransaction(
        CreateTransactionFromAiRequestModel.fromDraft(draft),
      );

      final confirmation = AiMessageModel(
        role: 'assistant',
        content: 'Transaksi berhasil disimpan ke riwayat transaksi kamu.',
        timeLabel: _timeLabel(DateTime.now()),
      );

      state = state.copyWith(
        messages: [...state.messages, confirmation],
        clearDraft: true,
      );
      return true;
    } on AppFailure catch (error) {
      state = state.copyWith(message: error.message);
      return false;
    } catch (error) {
      state = state.copyWith(message: error.toString());
      return false;
    }
  }

  void discardDraftTransaction() {
    state = state.copyWith(clearDraft: true);
  }

  String _timeLabel(DateTime dateTime) {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}

final aiRepositoryProvider = Provider<AiRepository>((ref) {
  return AiRepositoryImpl();
});

final aiAdvisorControllerProvider =
    StateNotifierProvider<AiAdvisorController, AiAdvisorState>((ref) {
      return AiAdvisorController(ref.watch(aiRepositoryProvider));
    });

final aiTransactionSavedRefreshProvider = Provider<void Function(WidgetRef)>((ref) {
  return (widgetRef) {
    widgetRef.read(dashboardControllerProvider.notifier).loadDashboard();
    widgetRef.read(transactionsControllerProvider.notifier).loadTransactions();
  };
});
