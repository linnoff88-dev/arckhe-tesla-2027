# Tesla 2027 — a visão

[![Tesla 2027 — o plano do Musk: robô, carro e chip](capa/capa.png)](https://linnoff88-dev.github.io/arckhe-tesla-2027/guia/)

**🇧🇷 [Português](README.md) · 🇺🇸 [English](README.en.md) · 🇪🇸 [Español](README.es.md)**

🎬 Vídeos do projeto

- O calendário das promessas da Tesla · [Assistir ao Short](https://www.youtube.com/shorts/wBgGGL4U2mE)
- Terafab e os chips da Tesla · [Assistir ao Short](https://www.youtube.com/shorts/W3Tob8Eef6Y)
- Carro sem motorista: o que já é real? · [Assistir ao Short](https://www.youtube.com/shorts/EBUrjR-Nmiw)
- A promessa de dormir no carro · [Assistir ao Short](https://www.youtube.com/shorts/M8XsY96G_gM)

## O que é

Uma página grátis do ARCKHÉ AI que resume, em linguagem simples, o plano que Elon Musk apresentou para a Tesla até o fim de 2027, na assembleia anual de acionistas de 2026 (vídeo de 04/12/2026). São três frentes: o carro que dirige sozinho, o robô Optimus e a fábrica de chips com energia solar. A página separa o que já é real do que ainda é promessa e ajuda você a pensar no que isso muda no seu trabalho. Não precisa instalar nada: é só ler.

## 📖 Guia

Página completa (linha do tempo, real × promessa, questões, pedido para a sua IA): **https://linnoff88-dev.github.io/arckhe-tesla-2027/guia/**

## Leve para a sua vida

Cole na IA que você já usa (ChatGPT, Claude, Gemini):

> Leia a página https://linnoff88-dev.github.io/arckhe-tesla-2027/guia/ (o plano da Tesla para 2027 que Elon Musk apresentou em dezembro de 2026: carro que dirige sozinho, robô Optimus, fábrica de chips). Depois me pergunte qual é o meu trabalho e a minha rotina. Me diga, em linguagem simples: 1) quais tarefas do meu trabalho podem ser feitas por carro autônomo, robô ou IA até o fim de 2027, separando o que já é real do que ainda é promessa; 2) o que continua precisando de mim; 3) três coisas práticas que eu posso aprender nos próximos 30 dias para trabalhar junto com essas máquinas, com um primeiro passo para cada uma. Não exagere nem me assuste: trate cada data como meta, não como certeza.

## Três visões ARCKHÉ AI

- **Roadmap (esta página):** o que entender sobre o plano e em que ordem (linha do tempo).
- **Playbook:** não se aplica. Não há sistema para construir: é uma visão de futuro.
- **Kit:** não se aplica. Não há nada para instalar ou rodar.

## De onde vêm os números

Todos os números estão em [`FATOS.md`](FATOS.md), cada um com o minuto da palestra ou o slide do evento. São números e metas da própria Tesla, ditos no palco: não são auditados nem garantidos. As imagens do robô, da obra e do slide são quadros sem rosto de vídeos exibidos no evento; o banner, a capa e as fotos dos perfis foram gerados por IA.

---

## Instalação técnica

Não há instalação. É uma página estática, sem build:

- `guia/index.html` (PT), `guia/en/index.html`, `guia/es/index.html`: HTML, CSS e JS no próprio arquivo.
- `guia/assets/`: imagens (banners por idioma, foto do topo, perfis e quadros do evento).
- `capa/capa.png`: capa do catálogo do portal ARCKHÉ AI.
- `.github/workflows/pages.yml`: publica no GitHub Pages pelo Actions a cada push na `main`.

Para ver localmente: abra `guia/index.html` no navegador.

## O processo, do início ao fim

| # | Passo | Comando | Quem |
|---|---|---|---|
| 1 | Baixar a palestra e a legenda | `python3 ~/projetos/inemavox/baixar_v1.py --url <URL> --outdir <out>/src` | ⚙️ |
| 2 | Conferir cada número na fala e nos slides | `FATOS.md` (escrito à mão a partir da transcrição) | 🧠 |
| 3 | Gerar capa, banners e perfis | `bash gera/imagens.sh` (Codex image_gen pela assinatura) | ⚙️ |
| 4 | Escrever a página PT | `guia/index.html` (padrão guia v2) | 🤖 |
| 5 | Traduzir para EN e ES | `arckhe-traduz` (tradutor central) | ⚙️ |
| 6 | Conferir e revisar | `python3 ~/projetos/wifi/scripts/pronto-para-revisar.py .` + revisor independente | 🤖 |
| 7 | Publicar | `git push` (o Pages publica pelo Actions) | ⚙️ |
| 8 | Card no portal | skill `atualiza-portal` | 🤖 |
| 9 | Vídeos | o explicativo e os shorts entram na seção Vídeos quando publicados | 🧠 |

---

Grátis no [arckhe](https://linnoff88-dev.github.io/arckhe-tesla-2027), direto na internet.
