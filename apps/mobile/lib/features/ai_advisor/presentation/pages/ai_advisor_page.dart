import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/features/ai_advisor/presentation/providers/ai_advisor_provider.dart';
import 'package:mobile/features/ai_advisor/presentation/state/ai_advisor_state.dart';
import 'package:mobile/features/ai_advisor/presentation/widgets/ai_transaction_draft_card.dart';
import 'package:mobile/features/ai_advisor/presentation/widgets/chat_bubble.dart';
import 'package:mobile/features/ai_advisor/presentation/widgets/chat_input_bar.dart';
import 'package:mobile/features/ai_advisor/presentation/widgets/quick_reply_chip.dart';

class AIAdvisorPage extends ConsumerStatefulWidget {
  const AIAdvisorPage({super.key, required this.userName, this.avatarUrl});

  final String userName;
  final String? avatarUrl;

  @override
  ConsumerState<AIAdvisorPage> createState() => _AIAdvisorPageState();
}

class _AIAdvisorPageState extends ConsumerState<AIAdvisorPage> {
  final _inputController = TextEditingController();

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(aiAdvisorControllerProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FF),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: Stack(
                children: [
                  _buildChatList(state),
                  if (state.isLoadingHistory)
                    const Positioned.fill(
                      child: Center(child: CircularProgressIndicator()),
                    ),
                ],
              ),
            ),
            _buildBottomActionArea(state),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: const Color(0xFFD8E3FB),
                backgroundImage: widget.avatarUrl != null && widget.avatarUrl!.isNotEmpty
                    ? NetworkImage(widget.avatarUrl!)
                    : null,
                child: widget.avatarUrl == null || widget.avatarUrl!.isEmpty
                    ? Text(
                        widget.userName.isNotEmpty
                            ? widget.userName[0].toUpperCase()
                            : 'F',
                        style: const TextStyle(
                          color: Color(0xFF111C2D),
                          fontWeight: FontWeight.w700,
                        ),
                      )
                    : null,
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Good morning,',
                    style: TextStyle(fontSize: 11, color: Color(0xFF727786)),
                  ),
                  Text(
                    widget.userName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111C2D),
                    ),
                  ),
                ],
              ),
            ],
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
          ),
        ],
      ),
    );
  }

  Widget _buildChatList(AiAdvisorState state) {
    final draft = state.currentDraft;
    final formattedDate = draft?.transactionDate != null
        ? '${draft!.transactionDate!.day}/${draft.transactionDate!.month}/${draft.transactionDate!.year}'
        : 'Today';

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 140),
      children: [
        for (final message in state.messages)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: ChatBubble(
              role: message.role,
              message: message.content,
              timeLabel: message.timeLabel,
            ),
          ),
        if (draft != null)
          Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 16),
            child: AiTransactionDraftCard(
              merchant: draft.merchant ?? 'Unknown Merchant',
              category: draft.category ?? 'Uncategorized',
              amount: draft.amount,
              currency: draft.currency,
              accountLabel: 'Primary Wallet',
              dateLabel: formattedDate,
              type: draft.type,
              onSaveTap: () async {
                final success = await ref
                    .read(aiAdvisorControllerProvider.notifier)
                    .saveDraftTransaction();
                if (!mounted) {
                  return;
                }
                if (success) {
                  ref.read(aiTransactionSavedRefreshProvider)(ref);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Transaction saved successfully.')),
                  );
                }
              },
              onEditTap: () {
                ref.read(aiAdvisorControllerProvider.notifier).discardDraftTransaction();
              },
            ),
          ),
      ],
    );
  }

  Widget _buildBottomActionArea(AiAdvisorState state) {
    return Container(
      color: const Color(0xFFF9F9FF).withValues(alpha: 0.95),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              children: [
                QuickReplyChip(
                  label: 'Yes, save it',
                  onTap: () => _sendQuickReply('Yes, save it'),
                ),
                const SizedBox(width: 8),
                QuickReplyChip(
                  label: 'Change category',
                  onTap: () => _sendQuickReply('Change category'),
                ),
                const SizedBox(width: 8),
                QuickReplyChip(
                  label: 'Show budget impact',
                  onTap: () => _sendQuickReply('Show budget impact'),
                ),
                const SizedBox(width: 8),
                QuickReplyChip(
                  label: 'More details',
                  onTap: () => _sendQuickReply('More details'),
                ),
              ],
            ),
          ),
          ChatInputBar(
            controller: _inputController,
            isSending: state.isSending,
            onSendTap: _sendMessage,
          ),
        ],
      ),
    );
  }

  void _sendMessage() {
    final text = _inputController.text.trim();
    if (text.isEmpty) {
      return;
    }
    _inputController.clear();
    ref.read(aiAdvisorControllerProvider.notifier).sendMessage(text);
  }

  void _sendQuickReply(String value) {
    ref.read(aiAdvisorControllerProvider.notifier).sendMessage(value);
  }
}
