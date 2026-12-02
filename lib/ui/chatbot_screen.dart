import 'package:flutter/material.dart';
import 'app_session.dart';
import 'skin_knowledge.dart';
import 'skin_labels.dart';
import 'app_theme.dart';

class _Msg {
  final String text;
  final bool fromUser;
  final bool typing;
  const _Msg(this.text, {this.fromUser = false, this.typing = false});
}

/// Chatbot skincare. Jawaban saat ini berbasis aturan sederhana (belum model NLP).
class ChatbotScreen extends StatefulWidget {
  ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scroll = ScrollController();
  final List<_Msg> _messages = [
    _Msg('Halo! Aku asisten SkinBalance. Tanyakan soal hasil scan, bahan aktif, atau urutan skincare ya.'),
  ];

  static const _suggestions = ['Hasil scan saya', 'Bahan aktif', 'Urutan skincare', 'Tips tidur'];

  @override
  void dispose() {
    _controller.dispose();
    _scroll.dispose();
    super.dispose();
  }

  String _reply(String q) {
    final t = q.toLowerCase();
    final s = AppSession.instance.latestScan;
    const note = '\n\nInformasi umum, bukan diagnosis medis.';

    if (t.contains('scan') || t.contains('hasil')) {
      if (s == null) {
        return 'Kamu belum punya hasil scan. Buka menu Scan di Beranda untuk mulai.';
      }
      final names = ingredientsFor(s.skinType, s.problems).take(3).map((e) => e.name).join(', ');
      final masalah = s.problems.isEmpty ? 'tidak ada masalah terdeteksi' : s.problems.join(', ');
      return 'Scan terakhirmu (${formatTanggal(s.date)}): kulit ${s.skinType.toLowerCase()}, masalah: $masalah. Bahan aktif yang relevan: $names.$note';
    }

    for (final i in kAllIngredients) {
      final key = i.name.toLowerCase().split(' ').first;
      if (t.contains(key)) {
        return '${i.name}: ${i.benefit}.\nCatatan: ${i.note}$note';
      }
    }

    for (final p in kSkinProblems) {
      if (t.contains(p.toLowerCase()) || (p == 'Berjerawat' && t.contains('jerawat'))) {
        final names = ingredientsFor('', [p]).take(3).map((e) => e.name).join(', ');
        return 'Untuk ${p.toLowerCase()}, bahan aktif yang sering dipakai: $names. ${kProblemInfo[p]?.desc ?? ''}.$note';
      }
    }

    if (t.contains('bahan')) {
      final list = s == null
          ? kAllIngredients.take(4).map((e) => e.name).join(', ')
          : ingredientsFor(s.skinType, s.problems).map((e) => e.name).join(', ');
      return s == null
          ? 'Beberapa bahan aktif populer: $list. Scan wajah dulu agar saranku sesuai kulitmu.'
          : 'Sesuai scan terakhirmu, bahan aktif yang relevan: $list.$note';
    }

    if (t.contains('urutan') || t.contains('rutin') || t.contains('langkah')) {
      return 'Pagi: pembersih, serum, pelembab, tabir surya.\nMalam: pembersih, serum, pelembab.\nTabir surya hanya dipakai di pagi hari.$note';
    }

    if (t.contains('tidur')) {
      return 'Orang dewasa umumnya dianjurkan tidur 7–9 jam per malam dengan jam tidur yang teratur. Tidur cukup mendukung kesehatan umum, termasuk kulit.$note';
    }

    if (t.contains('makan') || t.contains('minum') || t.contains('air')) {
      return 'Padukan sayur, buah, protein, dan cukup air putih (sekitar 1,5–2 liter per hari untuk kebanyakan orang dewasa).$note';
    }

    return 'Aku belum paham pertanyaan itu. Coba tanya soal hasil scan, bahan aktif, urutan skincare, atau masalah kulit seperti jerawat dan kusam.';
  }

  void _scrollDown() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _send(String raw) {
    final text = raw.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(_Msg(text, fromUser: true));
      _messages.add(_Msg('', typing: true));
      _controller.clear();
    });
    _scrollDown();

    Future.delayed(Duration(milliseconds: 700), () {
      if (!mounted) return;
      setState(() {
        _messages.removeWhere((m) => m.typing);
        _messages.add(_Msg(_reply(text)));
      });
      _scrollDown();
    });
  }

  Widget _botAvatar() {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(gradient: kBrandGradient, shape: BoxShape.circle),
      child: Icon(Icons.spa_rounded, color: Colors.white, size: 17),
    );
  }

  Widget _bubble(_Msg m, double maxWidth) {
    if (m.fromUser) {
      return Align(
        alignment: Alignment.centerRight,
        child: Container(
          margin: EdgeInsets.symmetric(vertical: 5),
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          constraints: BoxConstraints(maxWidth: maxWidth),
          decoration: BoxDecoration(
            gradient: kBrandGradient,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(5),
            ),
            boxShadow: AppShadows.lift,
          ),
          child: Text(m.text,
              style: TextStyle(color: Colors.white, fontSize: 14, height: 1.4)),
        ),
      );
    }
    return Align(
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _botAvatar(),
          SizedBox(width: 8),
          Container(
            margin: EdgeInsets.symmetric(vertical: 5),
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            constraints: BoxConstraints(maxWidth: maxWidth - 40),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
                bottomLeft: Radius.circular(5),
                bottomRight: Radius.circular(20),
              ),
              boxShadow: AppShadows.soft,
            ),
            child: m.typing
                ? SizedBox(
                    width: 36,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        for (int i = 0; i < 3; i++)
                          Container(
                            width: 7,
                            height: 7,
                            decoration: BoxDecoration(
                              color: AppColors.peach,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                  )
                : Text(m.text, style: TextStyle(fontSize: 14, height: 1.45)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final maxWidth = MediaQuery.of(context).size.width * 0.78;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(24, 16, 24, 8),
              child: Row(
                children: [
                  AppBackButton(),
                  SizedBox(width: 14),
                  _botAvatar(),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Asisten SkinBalance',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w800)),
                        Row(
                          children: [
                            Container(
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(
                                color: AppColors.sage,
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: 5),
                            Text('Siap membantu',
                                style: TextStyle(
                                    fontSize: 11, color: AppColors.inkSoft)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                controller: _scroll,
                padding: EdgeInsets.fromLTRB(20, 12, 20, 12),
                children: [for (final m in _messages) _bubble(m, maxWidth)],
              ),
            ),
            Container(
              padding: EdgeInsets.fromLTRB(16, 12, 16, 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
                boxShadow: [
                  BoxShadow(
                      color: Color(0x14000000), blurRadius: 20, offset: Offset(0, -6)),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 38,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _suggestions.length,
                      separatorBuilder: (_, __) => SizedBox(width: 8),
                      itemBuilder: (_, i) => Pill(
                        _suggestions[i],
                        onTap: () => _send(_suggestions[i]),
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          textInputAction: TextInputAction.send,
                          onSubmitted: _send,
                          decoration: InputDecoration(
                            hintText: 'Tulis pertanyaan',
                            fillColor: Color(0xFFF8F2EE),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(26),
                              borderSide: BorderSide.none,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(26),
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(26),
                              borderSide: BorderSide(color: AppColors.coral, width: 1.4),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      GestureDetector(
                        onTap: () => _send(_controller.text),
                        child: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            gradient: kBrandGradient,
                            shape: BoxShape.circle,
                            boxShadow: AppShadows.lift,
                          ),
                          child: Icon(Icons.send_rounded, color: Colors.white, size: 21),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
