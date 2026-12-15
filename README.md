# Gênio Quiz EoUser

Quiz web mobile-first inspirado nos jogos de pegadinhas clássicos, com perguntas sobre o canal **EoUserAmong**.

## Como jogar
- Abra `index.html` em um navegador ou publique o repositório com GitHub Pages.
- São 30 perguntas, cada uma com quatro alternativas.
- As perguntas 6, 12, 18, 24 e 30 são desafios de interação/trollagens.
- Uma resposta errada reinicia o jogo na pergunta 1.
- O jogo não apresenta uma tela de gabarito.

## Avatar
- `eouser-skin.webp`: avatar enviado pelo criador, com fundo transparente, usado nas telas inicial e final.

## Validação e publicação
- O workflow `.github/workflows/pages.yml` verifica a sintaxe de `script.js` e publica o site no GitHub Pages quando o Actions e o Pages estiverem habilitados.
- Este projeto é um jogo web (HTML/CSS/JavaScript), portanto não gera APK Android por compilação nativa.

## Arquivos
- `index.html`: estrutura do jogo.
- `style.css`: visual responsivo.
- `script.js`: perguntas, validação e mecânicas.

## Publicar no GitHub Pages
1. Abra **Settings** do repositório.
2. Entre em **Pages**.
3. Em **Build and deployment**, selecione **Deploy from a branch**.
4. Selecione a branch `main` e a pasta `/ (root)`.
5. Salve e aguarde a publicação.

Projeto brasileiro.