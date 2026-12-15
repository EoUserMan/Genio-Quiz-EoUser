const questions = [
 {q:"Em que dia o canal EoUserAmong foi criado?",o:["10 de fevereiro de 2025","10 de março de 2025","15 de fevereiro de 2024","15 de fevereiro de 2025"],a:0},
 {q:"Antes de Among Us, qual era o tema do canal?",o:["Minecraft","Roblox","Free Fire","Geometry Dash"],a:1},
 {q:"Qual foi o título do Short publicado em 6 de dezembro com a frase que virou meme?",o:["QUEM ENTENDEU ENTENDEU","5 KILLS CARA","COMO?","minha função e preguiça"],a:0},
 {q:"Qual destes é o título do vídeo publicado em 5 de dezembro?",o:["A AI CHAVINHO","Pangeia","Mimir","AURA"],a:1},
 {q:"Qual vídeo do canal fala de um mod que permite começar uma partida com uma pessoa?",o:["EU CRIEI UM MOD QUE DÁ PRA COMEÇAR UMA PARTIDA COM 1 PESSOA??????","Among us mas se eu morrer o vídeo acaba","Eu sou o Rei do Among","Como provar inocência no among us"],a:0},
 {type:"tap",q:"Você acha que sabe tudo? Então encontre o pequeno E escondido.",o:["A","B","C","D"],prompt:"Não escolha uma alternativa. Procure o símbolo escondido na tela.",target:"E"},
 {q:"Qual é o título do Short publicado em 5 de dezembro?",o:["Pangeia","BEBÊ 🍼 #amongus","AURA #amongus","AI CHAVINHO #amongus"],a:0},
 {q:"Qual série de Shorts começou com o vídeo publicado em 5 de novembro?",o:["POV: CAQUIFOBIA","TIERLIST DE YOUTUBERS #1","AURA","BEBÊ"],a:1},
 {q:"Complete o título: “Among us mas se eu morrer...”",o:["...todo mundo perde","...o vídeo acaba","...eu viro fantasma","...a partida reinicia"],a:1},
 {q:"Qual é o título exato do Short publicado em 11 de novembro?",o:["nova função do among hehe","amei essa função","AI CHAVINHO","AURA"],a:0},
 {q:"Qual destes títulos apareceu no canal em 13 de novembro?",o:["o Influencer tá na maldade","Rapaz... eu sou um alienígena","Socorro @MiguelGamesyt.","Eu sou o Rei do Among"],a:0},
 {type:"drag",q:"Essa pergunta não quer uma resposta. Arraste o título para o espaço vazio.",o:["A","B","C","D"],prompt:"Segure o título e solte dentro da área pontilhada.",target:"ARRASTE-ME",drop:"SOLTE AQUI"},
 {q:"Qual foi o título do Short publicado em 16 de novembro?",o:["jogar no Touch e Fogo 🔥🔥","POV: PRETOFOBIA","POV: CAQUIFOBIA","AURA"],a:0},
 {q:"Qual cor aparece no título “POV: TEORIA DO ROSADO”?",o:["Verde","Rosado","Ciano","Caqui"],a:1},
 {q:"Qual vídeo tem “CHAVINHO” no título?",o:["AI CHAVINHO #amongus","A AI DO AMONG","Chaves no Among Us","O Chavinho voltou"],a:0},
 {q:"Qual é o título do tutorial creditado a LukeGreen?",o:["Como ganhar sempre no among us","Como provar inocência no among us","Como ser impostor","Como achar o impostor"],a:1},
 {q:"Qual destes títulos de POV foi publicado em 22 de novembro?",o:["POV: CIANOFOBICO","POV: VERMELHOFOBIA","POV: CAQUIFOBIA","POV: PRETOFOBIA"],a:0},
 {type:"wait",q:"Calma... não toque em nada ainda.",o:["Continuar","Pular","Esperar","Desistir"],prompt:"Espere a contagem terminar para revelar o próximo passo."},
 {q:"Qual é o título do Short publicado em 28 de novembro?",o:["BEBÊ 🍼 #amongus","AURA #amongus","Mimir #amongus","six seven🔥🔥🔥"],a:0},
 {q:"Complete o título: “MINHA FUNÇÃO É...”",o:["...IMPOSTOR","...PREGUIÇA","...MÉDICO","...INFLUENCER"],a:1},
 {q:"Qual título foi publicado em 30 de novembro?",o:["ESSES VIDEOS IRRITAM","I will stick with you","Socorro @MiguelGamesyt.","Pangeia"],a:0},
 {q:"Qual título em inglês apareceu em dois Shorts seguidos no início de dezembro?",o:["Stay with me","I will stick with you","Among us forever","Don't leave me"],a:1},
 {q:"Qual é o título do Short publicado em 4 de dezembro às 16h?",o:["Pangeia","Socorro @MiguelGamesyt.","Rapaz... eu sou um alienígena","virei USERNAOFOBICO no among us"],a:1},
 {type:"rotate",q:"Seu celular também faz parte do desafio. Vire o aparelho de cabeça para baixo.",o:["A","B","C","D"],prompt:"Gire o celular até ficar de cabeça para baixo. Se o navegador não detectar o sensor, use o botão de alternativa de movimento."},
 {q:"Complete o título: “Rapaz... eu sou um...”",o:["...impostor","...alienígena","...caqui","...mentalista"],a:1},
 {q:"Qual Short tem o título “Mimir #amongus”?",o:["O publicado em 6 de dezembro","O publicado em 1 de dezembro","O publicado em 10 de dezembro","O publicado em 14 de dezembro"],a:0},
 {q:"Qual é o título do Short que fala de uma partida com 67 pessoas?",o:["67 pessoas nessa partida (nem tô zuando)","67 impostores no Among Us","A maior partida do mundo","67 pessoas e um impostor"],a:0},
 {q:"Qual destes títulos foi publicado em 11 de dezembro?",o:["Eu sou o Rei do Among","Pangeia","BEBÊ 🍼","AURA"],a:0},
 {q:"Qual é o título do Short publicado em 14 de dezembro?",o:["Mimir","six seven🔥🔥🔥","I will stick with you","AURA"],a:1},
 {type:"final",q:"PERGUNTA 30. Você chegou até aqui... mas será que consegue clicar no número certo?",o:["30","30","30","30"],prompt:"As quatro alternativas são uma distração. Encontre o número 30 escondido."}
];
const errors=[
 "Você não me conhece nem um pouco né? Volta para o começo!",
 "Ih... essa memória tá falhando. Comece de novo!",
 "Resposta errada! O EoUser ficou decepcionado.",
 "Quase! Mas aqui não existe segunda chance.",
 "Não foi dessa vez. Recomece e preste atenção!",
 "Você caiu nessa? Volte para a pergunta 1!"
];
const $=id=>document.getElementById(id);
let current=0,locked=false,waitTimer=null,orientationHandler=null;
const intro=$("intro"),game=$("game"),result=$("result");
function showScreen(screen){[intro,game,result].forEach(s=>s.classList.add("hidden"));screen.classList.remove("hidden");}
function start(){if(waitTimer)clearInterval(waitTimer);waitTimer=null;current=0;locked=false;showScreen(game);render();}
function render(){
 const item=questions[current],n=current+1;
 locked=false;$("progress-label").textContent=`PERGUNTA ${String(n).padStart(2,"0")} / 30`;
 $("progress-percent").textContent=Math.round(n/30*100)+"%";$("progress-fill").style.width=n/30*100+"%";
 $("question-number").textContent=String(n).padStart(2,"0");$("question").textContent=item.q;
 $("category").textContent=item.type?"TESTE DE ATENÇÃO":"CONHECIMENTO DO CANAL";
 $("subtext").textContent=item.type?"Pegadinha detectada. Pense fora da caixa.":"";
 $("options").innerHTML="";$("trick-area").innerHTML="";$("trick-area").classList.add("hidden");
 $("feedback").className="feedback hidden";$("continue").classList.add("hidden");
 item.o.forEach((choice,i)=>{const b=document.createElement("button");b.className="option";b.innerHTML='<span class="option-letter">'+String.fromCharCode(65+i)+'</span><span></span>';b.lastChild.textContent=choice;b.addEventListener("click",()=>item.type?wrong():answer(i));$("options").appendChild(b);});
 if(item.type)setupTrick(item);
}
function lockOptions(){[...$("options").children].forEach(b=>b.disabled=true);}
function wrong(){if(locked)return;locked=true;lockOptions();$("feedback").textContent=errors[current%errors.length];$("feedback").className="feedback bad";$("continue").textContent="VOLTAR AO INÍCIO ↻";$("continue").classList.remove("hidden");$("continue").onclick=()=>start();}
function answer(i){if(locked)return;if(i===questions[current].a){locked=true;lockOptions();next();}else wrong();}
function next(){current++;if(current>=questions.length){showScreen(result);return;}render();}
function successTrick(message){if(locked)return;locked=true;$("trick-area").innerHTML="";$("feedback").textContent=message;$("feedback").className="feedback good";$("continue").classList.remove("hidden");$("continue").textContent="PRÓXIMA PERGUNTA →";$("continue").onclick=next;}
function setupTrick(item){
 const area=$("trick-area");area.classList.remove("hidden");
 const p=document.createElement("p");p.textContent=item.prompt;area.appendChild(p);
 if(item.type==="tap"){
   const fake=document.createElement("span");fake.className="trick-target";fake.textContent="·";fake.style.opacity=".2";fake.style.marginRight="10px";area.appendChild(fake);
   const target=document.createElement("button");target.className="trick-target";target.textContent="E";target.style.position="absolute";target.style.left="calc(50% - 125px)";target.style.top="54%";target.style.opacity=".35";target.style.fontSize="10px";target.setAttribute("aria-label","Símbolo escondido");target.onclick=()=>successTrick("Boa! Você encontrou o símbolo escondido.");area.appendChild(target);
 }
 if(item.type==="drag"){
   const drag=document.createElement("div");drag.className="trick-target";drag.textContent=item.target;drag.draggable=true;drag.style.cursor="grab";
   const drop=document.createElement("div");drop.className="drag-target";drop.textContent=item.drop;
   drag.addEventListener("dragstart",e=>e.dataTransfer.setData("text/plain","eouser"));
   drop.addEventListener("dragover",e=>e.preventDefault());
   drop.addEventListener("drop",e=>{e.preventDefault();successTrick("Você sacou a pegadinha!");});
   let startY=0;drag.addEventListener("touchstart",e=>{startY=e.touches[0].clientY;},{passive:true});drag.addEventListener("touchend",e=>{if(Math.abs(e.changedTouches[0].clientY-startY)>15)successTrick("Você sacou a pegadinha!");});
   area.append(drag,drop);
 }
 if(item.type==="wait"){
   const count=document.createElement("strong");count.textContent="5";count.style.fontSize="28px";area.appendChild(count);
   let t=5;waitTimer=setInterval(()=>{t--;count.textContent=t;if(t<=0){clearInterval(waitTimer);const b=document.createElement("button");b.className="trick-target";b.textContent="AGORA";b.onclick=()=>successTrick("A paciência valeu a pena.");area.appendChild(b);}},1000);
 }
 if(item.type==="hold"){
   const b=document.createElement("button");b.className="trick-target";b.textContent=item.target;let timer=null,done=false;
   const down=()=>{if(done)return;b.textContent="NÃO SOLTE...";timer=setTimeout(()=>{done=true;b.textContent="CONSEGUIU!";successTrick("Você segurou até o fim!");},3000);};
   const up=()=>{if(timer&&!done){clearTimeout(timer);timer=null;b.textContent=item.target;}};
   b.addEventListener("pointerdown",down);["pointerup","pointerleave","pointercancel"].forEach(ev=>b.addEventListener(ev,up));area.appendChild(b);
 }
 if(item.type==="final"){
   const target=document.createElement("button");target.className="trick-target";target.textContent="30";target.style.position="absolute";target.style.right="9%";target.style.bottom="13%";target.style.opacity=".3";target.style.fontSize="12px";target.onclick=()=>successTrick("VOCÊ ENCONTROU O ÚLTIMO SEGREDO!");area.appendChild(target);
 }
}
$("start").addEventListener("click",start);$("restart").addEventListener("click",start);

// Mensagens diferentes para cada pergunta errada.
errors.splice(0, errors.length,
 "Você não me conhece nem um pouco né? Volta para o começo!",
 "Essa memória de Among Us tá meio suspeita... recomece!",
 "Eita, confundiu os vídeos! Volte à pergunta 1.",
 "O impostor da memória atacou. Tente de novo!",
 "Essa resposta não passou pela reunião. Recomece!",
 "Você caiu na pegadinha e ainda errou? Volte!",
 "Nem o Crewmate mais distraído erraria essa...",
 "O EoUser tá vendo isso! Comece de novo.",
 "Resposta errada! Seu conhecimento foi ejetado.",
 "Essa não! Volte para o início do desafio.",
 "Você pulou algum vídeo? Recomece e tente lembrar.",
 "O cérebro deu tela preta. Bora do começo!",
 "Essa resposta foi mais suspeita que um vent.",
 "Não foi dessa vez. Refaça o caminho.",
 "A memória te sabotou. Volte à primeira pergunta.",
 "Você perdeu a reunião! Comece de novo.",
 "Esse chute não convenceu ninguém. Tente novamente.",
 "O impostor venceu sua memória. Volte ao início.",
 "Quase, mas não! O desafio recomeça.",
 "Você confundiu os Shorts! Tente outra vez.",
 "Essa resposta não tem álibi. Recomece!",
 "O EoUser não deixaria passar essa. Volte!",
 "Você foi eliminado da pergunta. Comece de novo.",
 "Essa memória precisa de uma atualização. Recomece.",
 "O sabotador desligou sua memória. Tente novamente.",
 "Você não escapou dessa. Volte para a pergunta 1.",
 "Resposta errada! A nave não vai esperar.",
 "Nem com mapa você achava essa resposta. Recomece.",
 "Essa foi de cair no espaço. Volte ao início.",
 "Fim de jogo! Quer dizer... começo de novo!"
);

// A pergunta 24 usa o sensor de orientação quando disponível e mantém um fallback.
const originalSetupTrick = setupTrick;
setupTrick = function(item){
  originalSetupTrick(item);
  if(item.type !== "rotate") return;
  const area=$("trick-area");
  const status=document.createElement("div");
  status.className="drag-target";
  status.textContent="Aguardando o celular ficar de cabeça para baixo...";
  const enable=document.createElement("button");
  enable.className="trick-target";
  enable.textContent="ATIVAR SENSOR";
  const fallback=document.createElement("button");
  fallback.className="trick-target";
  fallback.style.marginLeft="8px";
  fallback.textContent="JÁ VIREI";
  const listen=()=>{
    const handler=(event)=>{
      const beta=event.beta;
      const angle=screen.orientation && typeof screen.orientation.angle === "number" ? screen.orientation.angle : window.orientation;
      if((typeof angle === "number" && Math.abs(angle) >= 150) || (typeof beta === "number" && beta < -60 && beta > -120)){
        window.removeEventListener("deviceorientation",handler);
        successTrick("Boa! O celular virou e você passou pela pegadinha.");
      }
    };
    window.addEventListener("deviceorientation",handler);
    status.textContent="Sensor ativo. Vire o aparelho 180 graus.";
  };
  enable.addEventListener("click",async()=>{
    try{
      if(typeof DeviceOrientationEvent !== "undefined" && typeof DeviceOrientationEvent.requestPermission === "function"){
        const permission=await DeviceOrientationEvent.requestPermission();
        if(permission !== "granted"){status.textContent="Permissão negada. Use JÁ VIREI como alternativa.";return;}
      }
      listen();
    }catch(e){status.textContent="Sensor indisponível. Use JÁ VIREI como alternativa.";}
  });
  fallback.addEventListener("click",()=>successTrick("Você completou o desafio de rotação!"));
  area.append(status,enable,fallback);
};
