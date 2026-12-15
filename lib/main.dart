import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

void main() => runApp(const EoQuizApp());

class EoQuizApp extends StatelessWidget {
  const EoQuizApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Gênio Quiz EoUser',
    theme: ThemeData.dark().copyWith(
      scaffoldBackgroundColor: const Color(0xFF090909),
      colorScheme: const ColorScheme.dark(primary: Color(0xFF9B4DFF), surface: Color(0xFF171717)),
    ),
    home: const QuizHome(),
  );
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final int? answer;
  final String? trick;
  const QuizQuestion(this.question, this.options, {this.answer, this.trick});
}

const questions = <QuizQuestion>[
  QuizQuestion('Em que dia o canal EoUserAmong foi criado?', ['10 de fevereiro de 2025','10 de março de 2025','15 de fevereiro de 2024','15 de fevereiro de 2025'], answer: 0),
  QuizQuestion('Antes de Among Us, qual era o tema do canal?', ['Minecraft','Roblox','Free Fire','Geometry Dash'], answer: 1),
  QuizQuestion('Qual foi o título do vídeo publicado em 6 de fevereiro de 2026?', ['QUEM ENTENDEU ENTENDEU','5 KILLS CARA','COMO?','minha função e preguiça'], answer: 0),
  QuizQuestion('Qual destes títulos é de um vídeo de meme publicado em 4 de dezembro?', ['Edit do Gotham Chess','A AI CHAVINHO','Nova função do Among Us','virei USERNAOFOBICO no among us'], answer: 3),
  QuizQuestion('Qual vídeo anuncia um mod que permite começar uma partida com uma pessoa?', ['EU CRIEI UM MOD QUE DÁ PRA COMEÇAR UMA PARTIDA COM 1 PESSOA??????','Among us mas se eu morrer o vídeo acaba','Eu sou o Rei do Among','Como provar inocência no among us'], answer: 0),
  QuizQuestion('Encontre o E escondido na tela.', ['A','B','C','D'], trick: 'tap'),
  QuizQuestion('Qual título aparece entre os vídeos do canal?', ['Pangeia','BEBÊ 🍼 #amongus','AURA #amongus','AI CHAVINHO #amongus'], answer: 0),
  QuizQuestion('Qual série aparece no canal?', ['POV: CAQUIFOBIA','TIERLIST DE YOUTUBERS #1','AURA','BEBÊ'], answer: 1),
  QuizQuestion('Complete o título: “Among us mas se eu morrer...”', ['...todo mundo perde','...o vídeo acaba','...eu viro fantasma','...a partida reinicia'], answer: 1),
  QuizQuestion('Qual é o título do Short “nova função...” ?', ['nova função do among hehe','amei essa função','AI CHAVINHO','AURA'], answer: 0),
  QuizQuestion('Qual destes títulos apareceu no canal?', ['o Influencer tá na maldade','Rapaz... eu sou um alienígena','Socorro @MiguelGamesyt.','Eu sou o Rei do Among'], answer: 0),
  QuizQuestion('Arraste o título até a área indicada.', ['A','B','C','D'], trick: 'drag'),
  QuizQuestion('Qual título de Short aparece no canal?', ['jogar no Touch e Fogo 🔥🔥','POV: PRETOFOBIA','POV: CAQUIFOBIA','AURA'], answer: 0),
  QuizQuestion('Qual cor aparece no título “POV: TEORIA DO ROSADO”?', ['Verde','Rosado','Ciano','Caqui'], answer: 1),
  QuizQuestion('Qual vídeo tem “CHAVINHO” no título?', ['AI CHAVINHO #amongus','A AI DO AMONG','Chaves no Among Us','O Chavinho voltou'], answer: 0),
  QuizQuestion('Qual é o título do vídeo sobre provar inocência?', ['Como ganhar sempre no among us','Como provar inocência no among us','Como ser impostor','Como achar o impostor'], answer: 1),
  QuizQuestion('Qual destes títulos de POV aparece no canal?', ['POV: CIANOFOBICO','POV: VERMELHOFOBIA','POV: CAQUIFOBIA','POV: PRETOFOBIA'], answer: 0),
  QuizQuestion('Não toque em nada. Espere a hora certa.', ['Continuar','Pular','Esperar','Desistir'], trick: 'wait'),
  QuizQuestion('Qual é o título do Short com “BEBÊ”?', ['BEBÊ 🍼 #amongus','AURA #amongus','Mimir #amongus','six seven🔥🔥🔥'], answer: 0),
  QuizQuestion('Complete o título: “MINHA FUNÇÃO É...”', ['...IMPOSTOR','...PREGUIÇA','...MÉDICO','...INFLUENCER'], answer: 1),
  QuizQuestion('Qual destes títulos aparece no canal?', ['ESSES VIDEOS IRRITAM','I will stick with you','Socorro @MiguelGamesyt.','Pangeia'], answer: 0),
  QuizQuestion('Qual título em inglês apareceu nos Shorts?', ['Stay with me','I will stick with you','Among us forever','Don’t leave me'], answer: 1),
  QuizQuestion('Qual título de vídeo foi publicado em 4 de dezembro?', ['Pangeia','Socorro @MiguelGamesyt.','Rapaz... eu sou um alienígena','virei USERNAOFOBICO no among us'], answer: 1),
  QuizQuestion('Vire o celular de cabeça para baixo.', ['A','B','C','D'], trick: 'rotate'),
  QuizQuestion('Complete o título: “Rapaz... eu sou um...”', ['...impostor','...alienígena','...caqui','...mentalista'], answer: 1),
  QuizQuestion('Qual Short tem o título “Mimir #amongus”?', ['O publicado em 6 de dezembro','O publicado em 1 de dezembro','O publicado em 10 de dezembro','O publicado em 14 de dezembro'], answer: 0),
  QuizQuestion('Qual é o título do vídeo sobre uma partida com 67 pessoas?', ['67 pessoas nessa partida (nem tô zuando)','67 impostores no Among Us','A maior partida do mundo','67 pessoas e um impostor'], answer: 0),
  QuizQuestion('Qual destes títulos aparece no canal?', ['Eu sou o Rei do Among','Pangeia','BEBÊ 🍼','AURA'], answer: 0),
  QuizQuestion('Qual é o título do Short publicado em 14 de dezembro?', ['Mimir','six seven🔥🔥🔥','I will stick with you','AURA'], answer: 1),
  QuizQuestion('Você chegou à última pergunta. Encontre o número 30 escondido.', ['30','30','30','30'], trick: 'final'),
];

const errors = [
 'Você não me conhece nem um pouco né? Volta para o começo!',
 'Essa memória de Among Us tá meio suspeita... recomece!',
 'Eita, confundiu os vídeos! Volte à pergunta 1.',
 'O impostor da memória atacou. Tente de novo!',
 'Essa resposta não passou pela reunião. Recomece!',
 'Você caiu na pegadinha e ainda errou? Volte!',
 'Nem o Crewmate mais distraído erraria essa...',
 'O EoUser tá vendo isso! Comece de novo.',
 'Resposta errada! Seu conhecimento foi ejetado.',
 'Essa não! Volte para o início do desafio.',
 'Você pulou algum vídeo? Recomece e tente lembrar.',
 'O cérebro deu tela preta. Bora do começo!',
 'Essa resposta foi mais suspeita que um vent.',
 'Não foi dessa vez. Refaça o caminho.',
 'A memória te sabotou. Volte à primeira pergunta.',
 'Você perdeu a reunião! Comece de novo.',
 'Esse chute não convenceu ninguém. Tente novamente.',
 'O impostor venceu sua memória. Volte ao início.',
 'Quase, mas não! O desafio recomeça.',
 'Você confundiu os Shorts! Tente outra vez.',
 'Essa resposta não tem álibi. Recomece!',
 'O EoUser não deixaria passar essa. Volte!',
 'Você foi eliminado da pergunta. Comece de novo.',
 'Essa memória precisa de uma atualização. Recomece.',
 'O sabotador desligou sua memória. Tente novamente.',
 'Você não escapou dessa. Volte para a pergunta 1.',
 'Resposta errada! A nave não vai esperar.',
 'Nem com mapa você achava essa resposta. Recomece.',
 'Essa foi de cair no espaço. Volte ao início.',
 'Fim de jogo! Quer dizer... começo de novo!'
];

class QuizHome extends StatefulWidget {
  const QuizHome({super.key});
  @override
  State<QuizHome> createState() => _QuizHomeState();
}

class _QuizHomeState extends State<QuizHome> {
  int index = -1;
  bool locked = false;
  String? feedback;
  bool passedTrick = false;
  int countdown = 5;
  Timer? timer;
  StreamSubscription<AccelerometerEvent>? sensor;
  bool rotating = false;
  bool waitStarted = false;

  @override
  void dispose() { timer?.cancel(); sensor?.cancel(); super.dispose(); }

  void start() {
    timer?.cancel(); sensor?.cancel();
    setState(() { index = 0; locked = false; feedback = null; passedTrick = false; rotating = false; waitStarted = false; });
  }

  void wrong() {
    if (locked) return;
    timer?.cancel(); sensor?.cancel();
    setState(() { locked = true; feedback = errors[index]; });
  }

  void next() {
    timer?.cancel(); sensor?.cancel();
    if (index == 29) {
      setState(() { index = 30; feedback = null; locked = true; });
    } else {
      setState(() { index++; locked = false; feedback = null; passedTrick = false; rotating = false; waitStarted = false; });
    }
  }

  void success(String message) {
    if (locked) return;
    timer?.cancel(); sensor?.cancel();
    setState(() { locked = true; passedTrick = true; feedback = message; });
  }

  void choose(int n) {
    if (locked) return;
    final q = questions[index];
    if (q.trick != null) { wrong(); return; }
    if (q.answer == n) next(); else wrong();
  }

  void beginWait() {
    countdown = 5;
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() => countdown--);
      if (countdown <= 0) { t.cancel(); }
    });
  }

  void beginRotate() {
    if (rotating) return;
    rotating = true;
    sensor = accelerometerEventStream().listen((e) {
      if (e.z < -7.5) success('Boa! Você virou o celular e passou.');
    }, onError: (_) {});
  }

  Widget trickWidget(String type) {
    switch (type) {
      case 'tap':
        return SizedBox(height: 150, child: Stack(children: [
          Positioned(left: 28, top: 22, child: Opacity(opacity: .18, child: GestureDetector(onTap: () => success('Você encontrou o E escondido!'), child: const Text('E', style: TextStyle(fontSize: 16))))),
          Positioned(right: 45, bottom: 18, child: Opacity(opacity: .25, child: GestureDetector(onTap: () => success('Você encontrou o E escondido!'), child: const Text('E', style: TextStyle(fontSize: 13))))),
          Positioned(left: 120, top: 60, child: Opacity(opacity: .12, child: GestureDetector(onTap: () => success('Você encontrou o E escondido!'), child: const Text('E', style: TextStyle(fontSize: 12))))),
        ]));
      case 'drag':
        return Column(children: [
          Draggable<String>(data: 'title', feedback: Material(color: Colors.transparent, child: _pill('ARRASTE-ME')), childWhenDragging: _pill('SEGURANDO...'), child: _pill('ARRASTE-ME')),
          const SizedBox(height: 24),
          DragTarget<String>(onAcceptWithDetails: (_) => success('Você sacou a pegadinha!'), builder: (context, candidates, rejects) => Container(width: 210, height: 70, alignment: Alignment.center, decoration: BoxDecoration(border: Border.all(color: Colors.deepPurpleAccent, width: 2, style: BorderStyle.solid), borderRadius: BorderRadius.circular(14)), child: const Text('SOLTE AQUI'))),
        ]);
      case 'wait':
        if (!waitStarted) { waitStarted = true; WidgetsBinding.instance.addPostFrameCallback((_) { if (mounted && index == 17 && !locked) beginWait(); }); }
        return Column(children: [Text(countdown > 0 ? '$countdown' : 'AGORA', style: const TextStyle(fontSize: 46, fontWeight: FontWeight.bold, color: Colors.deepPurpleAccent)), if (countdown <= 0) ElevatedButton(onPressed: () => success('A paciência valeu a pena.'), child: const Text('CONTINUAR'))]);
      case 'rotate':
        return Column(children: [const Icon(Icons.screen_rotation, size: 54, color: Colors.deepPurpleAccent), const SizedBox(height: 12), ElevatedButton(onPressed: beginRotate, child: const Text('ATIVAR SENSOR')), TextButton(onPressed: () => success('Você completou o desafio de rotação!'), child: const Text('JÁ VIREI'))]);
      case 'final':
        return SizedBox(height: 140, child: Stack(children: [
          Positioned(right: 20, bottom: 10, child: Opacity(opacity: .25, child: GestureDetector(onTap: () => success('VOCÊ ENCONTROU O ÚLTIMO SEGREDO!'), child: const Text('30', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold))))),
          Positioned(left: 35, top: 8, child: Opacity(opacity: .16, child: GestureDetector(onTap: () => success('VOCÊ ENCONTROU O ÚLTIMO SEGREDO!'), child: const Text('30', style: TextStyle(fontSize: 13))))),
        ]));
      default: return const SizedBox.shrink();
    }
  }

  Widget _pill(String text) => Container(padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14), decoration: BoxDecoration(color: const Color(0xFF8B35F5), borderRadius: BorderRadius.circular(12)), child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)));

  @override
  Widget build(BuildContext context) {
    if (index == -1) return Scaffold(body: SafeArea(child: Center(child: SingleChildScrollView(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Image.asset('eouser-skin.webp', width: 220, height: 220, fit: BoxFit.contain),
      const SizedBox(height: 16), const Text('GÊNIO QUIZ', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, letterSpacing: 2)),
      const Text('EOUSER', style: TextStyle(color: Color(0xFFAD6AFF), fontSize: 24, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8), const Text('30 perguntas. Você conhece mesmo o canal?', textAlign: TextAlign.center),
      const SizedBox(height: 28), ElevatedButton(style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16)), onPressed: start, child: const Text('COMEÇAR')),
    ])))));
    if (index >= 30) return Scaffold(body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Image.asset('eouser-skin.webp', width: 180, height: 180, fit: BoxFit.contain),
      const Text('VOCÊ CONSEGUIU!', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
      const Text('Você conhece o EoUserAmong!', style: TextStyle(color: Colors.white70)),
      const SizedBox(height: 24), ElevatedButton(onPressed: () => setState(() { index = -1; rotating = false; }), child: const Text('VOLTAR AO INÍCIO')),
    ])));
    final q = questions[index];
    return Scaffold(body: SafeArea(child: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('PERGUNTA ${index + 1} / 30', style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1)), const Icon(Icons.bolt, color: Color(0xFFAD6AFF))]),
      const SizedBox(height: 10),
      ClipRRect(borderRadius: BorderRadius.circular(20), child: LinearProgressIndicator(value: (index + 1) / 30, minHeight: 7, backgroundColor: Colors.white12, color: const Color(0xFF9B4DFF))),
      const SizedBox(height: 28),
      Text(q.trick == null ? 'CONHECIMENTO DO CANAL' : 'TESTE DE ATENÇÃO', style: const TextStyle(color: Color(0xFFB982FF), fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
      const SizedBox(height: 12),
      Text(q.question, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
      const SizedBox(height: 22),
      ...List.generate(4, (i) => Padding(padding: const EdgeInsets.only(bottom: 10), child: OutlinedButton(
        style: OutlinedButton.styleFrom(alignment: Alignment.centerLeft, padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16), side: const BorderSide(color: Colors.white24), foregroundColor: Colors.white),
        onPressed: locked ? null : () => choose(i),
        child: Text('${String.fromCharCode(65+i)}   ${q.options[i]}'),
      ))),
      if (q.trick != null && !locked) Expanded(child: Center(child: trickWidget(q.trick!))),
      if (feedback != null) Container(margin: const EdgeInsets.only(top: 14), padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: passedTrick ? Colors.green.withOpacity(.15) : Colors.red.withOpacity(.15), borderRadius: BorderRadius.circular(12)), child: Text(feedback!, textAlign: TextAlign.center, style: TextStyle(color: passedTrick ? Colors.greenAccent : Colors.redAccent, fontWeight: FontWeight.bold))),
      if (locked) Padding(padding: const EdgeInsets.only(top: 12), child: ElevatedButton(onPressed: passedTrick ? next : start, child: Text(passedTrick ? 'PRÓXIMA PERGUNTA' : 'VOLTAR AO INÍCIO ↻'))),
    ]))));
  }
}
