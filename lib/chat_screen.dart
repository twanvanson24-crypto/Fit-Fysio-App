import 'package:flutter/material.dart';

const _petrol = Color(0xFF00868F);
const _petrolLight = Color(0xFFE0F4F5);
const _background = Color(0xFFF2F5F7);
const _textDark = Color(0xFF1A2C34);
const _textMid = Color(0xFF5A7178);

// ─────────────────────────────────────────────
// MODEL
// ─────────────────────────────────────────────
class ChatMessage {
  final String text;
  final bool isPatient;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isPatient,
    required this.timestamp,
  });
}

// ─────────────────────────────────────────────
// CHAT SCREEN
// ─────────────────────────────────────────────
class ChatScreen extends StatefulWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<ChatMessage> _messages = [
    ChatMessage(
      text:
          'Goedendag! U kunt hier vragen stellen aan uw fysiotherapeut. We reageren binnen 1 werkdag.',
      isPatient: false,
      timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
    ),
    ChatMessage(
      text: 'Hoe gaat het met de heupstretch oefeningen? Voelt u verbetering?',
      isPatient: false,
      timestamp: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    ChatMessage(
      text:
          'Ja, het gaat beter! Maar ik voel soms nog wat spanning aan de linkerkant.',
      isPatient: true,
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    ChatMessage(
      text:
          'Dat is normaal in het begin. Blijf de oefening rustig uitvoeren en stop bij pijn boven 4 op de VAS-schaal.',
      isPatient: false,
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
    ),
  ];

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(
        ChatMessage(text: text, isPatient: true, timestamp: DateTime.now()),
      );
      _controller.clear();
    });

    // Scroll naar beneden
    Future.delayed(const Duration(milliseconds: 100), () {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });

    // Dummy auto-reply
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _messages.add(
            ChatMessage(
              text:
                  'Bedankt voor uw bericht. Uw fysiotherapeut reageert zo snel mogelijk.',
              isPatient: false,
              timestamp: DateTime.now(),
            ),
          );
        });
        Future.delayed(const Duration(milliseconds: 100), () {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        });
      }
    });
  }

  String _formatTime(DateTime dt) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inMinutes < 1) return 'Nu';
    if (diff.inHours < 1) return '${diff.inMinutes} min geleden';
    if (diff.inDays < 1) return '${diff.inHours}u geleden';
    return '${diff.inDays}d geleden';
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: _textDark,
        elevation: 0,
        titleSpacing: 0,
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: _petrolLight,
              radius: 18,
              child: const Icon(
                Icons.medical_services_rounded,
                color: _petrol,
                size: 18,
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Fysiotherapeut',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: _textDark,
                  ),
                ),
                Text(
                  'Reageert binnen 1 werkdag',
                  style: TextStyle(fontSize: 11, color: _textMid),
                ),
              ],
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: const Color(0xFFEEEEEE)),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return _buildBubble(msg);
              },
            ),
          ),
          _buildInputBar(),
        ],
      ),
    );
  }

  Widget _buildBubble(ChatMessage msg) {
    final isPatient = msg.isPatient;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: isPatient
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isPatient) ...[
            CircleAvatar(
              backgroundColor: _petrolLight,
              radius: 14,
              child: const Icon(
                Icons.medical_services_rounded,
                color: _petrol,
                size: 14,
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Column(
              crossAxisAlignment: isPatient
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isPatient ? _petrol : Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(16),
                      topRight: const Radius.circular(16),
                      bottomLeft: Radius.circular(isPatient ? 16 : 4),
                      bottomRight: Radius.circular(isPatient ? 4 : 16),
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x0A000000),
                        blurRadius: 6,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    msg.text,
                    style: TextStyle(
                      color: isPatient ? Colors.white : _textDark,
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _formatTime(msg.timestamp),
                  style: const TextStyle(color: _textMid, fontSize: 10),
                ),
              ],
            ),
          ),
          if (isPatient) ...[
            const SizedBox(width: 8),
            CircleAvatar(
              backgroundColor: _petrolLight,
              radius: 14,
              child: const Text(
                'P',
                style: TextStyle(
                  color: _petrol,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x10000000),
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: _background,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: TextField(
                  controller: _controller,
                  maxLines: null,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    hintText: 'Stel een vraag...',
                    hintStyle: TextStyle(color: _textMid, fontSize: 14),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                  ),
                  onSubmitted: (_) => _sendMessage(),
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: _sendMessage,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: _petrol,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: _petrol.withOpacity(0.35),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.send_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
