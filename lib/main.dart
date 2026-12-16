import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:google_fonts/google_fonts.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations(const [
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  runApp(const EoQuizApp());
}

class EoQuizApp extends StatelessWidget {
  const EoQuizApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Genio Quiz EoUser',
    theme: ThemeData.light().copyWith(
      scaffoldBackgroundColor: Colors.white,
      colorScheme: const ColorScheme.light(primary: Color(0xFF9B4DFF), surface: Colors.white),
      textTheme: GoogleFonts.caveatTextTheme(ThemeData.light().textTheme).apply(bodyColor: Colors.black, displayColor: Colors.black),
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
  QuizQuestion('Qual título de vídeo publicado em 4 de dezembro aparece no canal?', ['Edit do Gotham Chess','A AI CHAVINHO','Nova função do Among Us','virei USERNAOFOBICO no among us'], answer: 3),
  QuizQuestion('Qual vídeo anuncia um mod que permite começar uma partida com uma pessoa?', ['EU CRIEI UM MOD QUE DÁ PRA COMEÇAR UMA PARTIDA COM 1 PESSOA??????','Among us mas se eu morrer o vídeo acaba','Eu sou o Rei do Among','Como provar inocência no among us'], answer: 0),
  QuizQuestion('Qual título aparece nos vídeos do canal?', ['A AI CHAVINHO','Tutorial de Minecraft','Pangeia 2','Como instalar Roblox'], answer: 0),
  QuizQuestion('Qual destes títulos tem um emoji no nome?', ['BEBÊ 🍼 #amongus','AURA #amongus','Pangeia','AI CHAVINHO #amongus'], answer: 0),
  QuizQuestion('Qual série aparece no canal?', ['POV: CAQUIFOBIA','TIERLIST DE YOUTUBERS #1','AURA','BEBÊ'], answer: 1),
  QuizQuestion('Complete o título: “Among us mas se eu morrer...”', ['...todo mundo perde','...o vídeo acaba','...eu viro fantasma','...a partida reinicia'], answer: 1),
  QuizQuestion('Qual é o título do Short “nova função...” ?', ['nova função do among hehe','amei essa função','AI CHAVINHO','AURA'], answer: 0),
  QuizQuestion('Qual destes títulos apareceu no canal?', ['o Influencer tá na maldade','Rapaz... eu sou um alienígena','Socorro @MiguelGamesyt.','Eu sou o Rei do Among'], answer: 0),
  QuizQuestion('Qual título do canal menciona um alienígena?', ['Eu sou o Rei do Among','Rapaz... eu sou um alienígena','AURA #amongus','BEBÊ 🍼 #amongus'], answer: 1),
  QuizQuestion('Qual título de Short aparece no canal?', ['jogar no Touch e Fogo 🔥🔥','POV: PRETOFOBIA','POV: CAQUIFOBIA','AURA'], answer: 0),
  QuizQuestion('Qual cor aparece no título “POV: TEORIA DO ROSADO”?', ['Verde','Rosado','Ciano','Caqui'], answer: 1),
  QuizQuestion('Qual vídeo tem “CHAVINHO” no título?', ['AI CHAVINHO #amongus','A AI DO AMONG','Chaves no Among Us','O Chavinho voltou'], answer: 0),
  QuizQuestion('Qual é o título do vídeo sobre provar inocência?', ['Como ganhar sempre no among us','Como provar inocência no among us','Como ser impostor','Como achar o impostor'], answer: 1),
  QuizQuestion('Qual destes títulos de POV aparece no canal?', ['POV: CIANOFOBICO','POV: VERMELHOFOBIA','POV: CAQUIFOBIA','POV: PRETOFOBIA'], answer: 0),
  QuizQuestion('Qual destes títulos é um Short de Among Us?', ['BEBÊ 🍼 #amongus','Tutorial de Roblox','Minecraft com amigos','Pangeia 2'], answer: 0),
  QuizQuestion('Qual é o título do Short com “BEBÊ”?', ['BEBÊ 🍼 #amongus','AURA #amongus','Mimir #amongus','six seven🔥🔥🔥'], answer: 0),
  QuizQuestion('Complete o título: “MINHA FUNÇÃO É...”', ['...IMPOSTOR','...PREGUIÇA','...MÉDICO','...INFLUENCER'], answer: 1),
  QuizQuestion('Qual destes títulos aparece no canal?', ['ESSES VIDEOS IRRITAM','I will stick with you','Socorro @MiguelGamesyt.','Pangeia'], answer: 0),
  QuizQuestion('Qual título em inglês apareceu nos Shorts?', ['Stay with me','I will stick with you','Among us forever','Don’t leave me'], answer: 1),
  QuizQuestion('Qual destes vídeos foi publicado em 4 de dezembro?', ['Pangeia','Socorro @MiguelGamesyt.','Rapaz... eu sou um alienígena','virei USERNAOFOBICO no among us'], answer: 1),
  QuizQuestion('Qual título menciona a quantidade de pessoas em uma partida?', ['67 pessoas nessa partida (nem tô zuando)','67 impostores no Among Us','A maior partida do mundo','67 pessoas e um impostor'], answer: 0),
  QuizQuestion('Complete o título: “Rapaz... eu sou um...”', ['...impostor','...alienígena','...caqui','...mentalista'], answer: 1),
  QuizQuestion('Qual Short tem o título “Mimir #amongus”?', ['O publicado em 6 de dezembro','O publicado em 1 de dezembro','O publicado em 10 de dezembro','O publicado em 14 de dezembro'], answer: 0),
  QuizQuestion('Qual título do canal fala de uma partida com 67 pessoas?', ['67 pessoas nessa partida (nem tô zuando)','67 impostores no Among Us','A maior partida do mundo','67 pessoas e um impostor'], answer: 0),
  QuizQuestion('Qual destes títulos aparece no canal?', ['Eu sou o Rei do Among','Pangeia','BEBÊ 🍼','AURA'], answer: 0),
  QuizQuestion('Qual é o título do Short publicado em 14 de dezembro?', ['Mimir','six seven🔥🔥🔥','I will stick with you','AURA'], answer: 1),
  QuizQuestion('Qual destes títulos aparece no canal?', ['Mimir #amongus','Pangeia 2','Tutorial de Minecraft','O segredo do Roblox'], answer: 0),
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

  Widget classicButton(String label, VoidCallback? onTap, {double height = 62}) {
    return SizedBox(
      height: height,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFAA7600),
          foregroundColor: Colors.black,
          disabledBackgroundColor: const Color(0xFFAA7600),
          disabledForegroundColor: Colors.black,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          shape: RoundedRectangleBorder(
            side: const BorderSide(color: Color(0xFF8D3D12), width: 4),
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(label, textAlign: TextAlign.center,
            style: GoogleFonts.caveat(fontSize: 27, fontWeight: FontWeight.w700)),
        ),
      ),
    );
  }

  void showInfo(String title, String body) {
    showDialog(context: context, builder: (_) => AlertDialog(
      backgroundColor: Colors.white,
      title: Text(title, style: GoogleFonts.caveat(fontSize: 30, color: Colors.black)),
      content: Text(body, style: GoogleFonts.caveat(fontSize: 22, color: Colors.black)),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('VOLTAR'))],
    ));
  }

  @override
  Widget build(BuildContext context) {
    if (index == -1) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(child: LayoutBuilder(builder: (context, constraints) =>
          SingleChildScrollView(child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
              child: LayoutBuilder(builder: (context, box) {
                final wide = MediaQuery.of(context).orientation == Orientation.landscape;
                if (wide) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(flex: 5, child: Center(
                        child: Image.asset('assets/genio_quiz_icon.jpg',
                          width: (box.maxWidth * 0.30).clamp(0.0, 250.0),
                          height: 250,
                          fit: BoxFit.contain,
                          filterQuality: FilterQuality.high),
                      )),
                      Expanded(flex: 6, child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Genio Quiz', textAlign: TextAlign.center,
                            style: GoogleFonts.caveat(fontSize: 54, fontWeight: FontWeight.w700, color: Colors.black)),
                          const SizedBox(height: 12),
                          Row(children: [
                            Expanded(child: classicButton('Começar', start, height: 66)),
                            const SizedBox(width: 10),
                            Expanded(child: classicButton('Instruções', () => showInfo('Instruções', 'Responda às 30 perguntas. Cuidado: algumas fases escondem pegadinhas! Se errar, você volta para a primeira pergunta.'), height: 66)),
                            const SizedBox(width: 10),
                            Expanded(child: classicButton('Créditos', () => showInfo('Créditos', 'Genio Quiz EoUser\\nFeito para os fãs do canal EoUserAmong.'), height: 66)),
                          ]),
                          const SizedBox(height: 14),
                          Text('Uma aventura cheia de pegadinhas!', textAlign: TextAlign.center,
                            style: GoogleFonts.caveat(fontSize: 22, color: Colors.black)),
                        ],
                      )),
                    ],
                  );
                }
                return Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text('Genio Quiz', style: GoogleFonts.caveat(fontSize: 58, fontWeight: FontWeight.w700, color: Colors.black)),
                  const SizedBox(height: 8),
                  Image.asset('assets/genio_quiz_icon.jpg', width: 230, height: 230, fit: BoxFit.contain, filterQuality: FilterQuality.high),
                  const SizedBox(height: 12),
                  SizedBox(width: 250, child: Column(children: [
                    classicButton('Começar', start, height: 58),
                    const SizedBox(height: 10),
                    classicButton('Instruções', () => showInfo('Instruções', 'Responda às 30 perguntas. Cuidado: algumas fases escondem pegadinhas! Se errar, você volta para a primeira pergunta.'), height: 58),
                    const SizedBox(height: 10),
                    classicButton('Créditos', () => showInfo('Créditos', 'Genio Quiz EoUser\\nFeito para os fãs do canal EoUserAmong.'), height: 58),
                  ])),
                  const SizedBox(height: 18),
                  Text('Uma aventura cheia de pegadinhas!', style: GoogleFonts.caveat(fontSize: 21, color: Colors.black)),
                ]);
              }),
            ),
          )),
        )),
      );
    }
    if (index >= 30) {
      return Scaffold(backgroundColor: Colors.white, body: SafeArea(child: Center(child: Column(
        mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('Parabéns!', style: GoogleFonts.caveat(fontSize: 54, fontWeight: FontWeight.bold, color: Colors.black)),
          Image.asset('eouser-skin.webp', width: 190, height: 190, fit: BoxFit.contain),
          Text('Você venceu o Gênio Quiz EoUser!', textAlign: TextAlign.center, style: GoogleFonts.caveat(fontSize: 28, color: Colors.black)),
          const SizedBox(height: 24),
          SizedBox(width: 230, child: classicButton('Voltar ao menu', () => setState(() { index = -1; rotating = false; }), height: 58)),
        ],
      ))));
    }
    final q = questions[index];
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(width: 48, height: 48, alignment: Alignment.center,
              decoration: BoxDecoration(color: const Color(0xFFB99ACB), shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF8D3D12), width: 4)),
              child: Text('${index + 1}.', style: GoogleFonts.caveat(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.black))),
            const Spacer(),
            Text('Genio Quiz EoUser', style: GoogleFonts.caveat(fontSize: 23, color: Colors.black)),
          ]),
          const SizedBox(height: 18),
          Expanded(flex: 3, child: Center(child: SingleChildScrollView(child: Text(
            q.question, textAlign: TextAlign.center,
            style: GoogleFonts.caveat(fontSize: 30, fontWeight: FontWeight.w700, color: Colors.black),
          )))),
          if (q.trick != null) Expanded(flex: 2, child: Center(child: trickWidget(q.trick!))),
          if (q.trick == null) const Spacer(flex: 1),
          Expanded(flex: 4, child: GridView.count(
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12,
            childAspectRatio: 8.5,
            children: List.generate(4, (i) => classicButton(q.options[i], locked ? null : () => choose(i), height: double.infinity)),
          )),
          if (feedback != null) Padding(padding: const EdgeInsets.only(top: 8), child: Text(feedback!, textAlign: TextAlign.center,
            style: GoogleFonts.caveat(fontSize: 23, fontWeight: FontWeight.bold, color: passedTrick ? Colors.green : Colors.red))),
          if (locked) Padding(padding: const EdgeInsets.only(top: 8), child: classicButton(
            passedTrick ? 'Próxima pergunta' : 'Voltar ao começo',
            passedTrick ? next : start, height: 48)),
          const SizedBox(height: 3),
          Align(alignment: Alignment.centerRight, child: Text('EoUserAmong', style: GoogleFonts.caveat(fontSize: 15, color: Colors.black54))),
        ]),
      )),
    );
  }
}
