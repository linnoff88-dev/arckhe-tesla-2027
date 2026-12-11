#!/bin/bash
# Imagens do guia tesla-2027 (Codex image_gen pela assinatura; nunca inemaimg). 07/12/2026.
R=/home/nmaldaner/projetos/tesla-2027
G=~/.claude/skills/projetos-landing-guia/assets/gerar-banner.sh
L=$R/gera
SIDES="robô humanoide branco e grafite de pé ao lado de um carro elétrico futurista sem volante, à noite, luz de estúdio neutra com contraluz azul fria, chão escuro refletindo"

banners() {
  bash $G --repo $R --title "TESLA 2027" --destaque "2027" --sub "O plano do Musk: robô, carro e chip" \
    --line "O que já é real, o que é promessa e o que muda para você" \
    --tiles "Linha do tempo,Real × promessa,Robô Optimus,Carro sozinho,Fábrica de chips,O que muda para você" --sides "$SIDES" > $L/banner-pt.log 2>&1
  bash $G --repo $R --title "TESLA 2027" --destaque "2027" --sub "O plano do Musk: robô, carro e chip" \
    --line "O que já é real, o que é promessa e o que muda para você" \
    --tiles "Linha do tempo,Real × promessa,Robô Optimus,Carro sozinho,Fábrica de chips,O que muda para você" --sides "$SIDES" --estilo grade --saida banner-grade > $L/grade-pt.log 2>&1
  bash $G --repo $R --lang en --saida banner-en --title "TESLA 2027" --destaque "2027" --sub "Musk's plan: robot, car and chip" \
    --line "What is real, what is a promise and what changes for you" \
    --tiles "Timeline,Real × promise,Optimus robot,Self-driving car,Chip factory,What changes for you" --sides "$SIDES" > $L/banner-en.log 2>&1
  bash $G --repo $R --lang en --saida banner-grade-en --estilo grade --title "TESLA 2027" --destaque "2027" --sub "Musk's plan: robot, car and chip" \
    --line "What is real, what is a promise and what changes for you" \
    --tiles "Timeline,Real × promise,Optimus robot,Self-driving car,Chip factory,What changes for you" --sides "$SIDES" > $L/grade-en.log 2>&1
  bash $G --repo $R --lang es --saida banner-es --title "TESLA 2027" --destaque "2027" --sub "El plan de Musk: robot, auto y chip" \
    --line "Qué ya es real, qué es promesa y qué cambia para ti" \
    --tiles "Línea de tiempo,Real × promesa,Robot Optimus,Auto autónomo,Fábrica de chips,Qué cambia para ti" --sides "$SIDES" > $L/banner-es.log 2>&1
  bash $G --repo $R --lang es --saida banner-grade-es --estilo grade --title "TESLA 2027" --destaque "2027" --sub "El plan de Musk: robot, auto y chip" \
    --line "Qué ya es real, qué es promesa y qué cambia para ti" \
    --tiles "Línea de tiempo,Real × promesa,Robot Optimus,Auto autónomo,Fábrica de chips,Qué cambia para ti" --sides "$SIDES" > $L/grade-es.log 2>&1
  echo banners-fim
}

capa() {
  node ~/.claude/skills/capa-arckhe/assets/gerar-capa.cjs --repo $R --title "O plano da Tesla para 2027" --cat "Visão de futuro" \
    --save-raw $R/guia/assets/hero.png --gerador auto > $L/capa.log 2>&1
  echo capa-fim
}

ESTILO="Horizontal 3:2 (1536x1024), fotografia publicitária de impacto, personagem nítido, luz de estúdio neutra com contraluz, cor viva do tema e amarelo só como pequeno acento (nunca banho âmbar ou sépia). Sem nenhum texto legível, sem logotipos, sem marcas, sem marca d'água."
declare -A P=(
 [quem-trabalhador]="Motorista de aplicativo brasileiro de uns 35 anos, sentado no carro parado à noite, olhando pensativo pelo para-brisa para um táxi elétrico futurista sem motorista passando na rua iluminada."
 [quem-curioso]="Família brasileira na sala de casa à noite, pai e filha adolescente rindo e apontando para um robô humanoide branco e grafite que dobra roupas sobre o sofá."
 [quem-empreendedor]="Pequena empresária brasileira de uns 45 anos na sua oficina/loja, de braços cruzados e sorriso confiante, com um tablet mostrando gráficos, e ao fundo, desfocado, um robô humanoide organizando prateleiras."
)
perfil() {
  k=$1; [ -s $R/gera/$k.png ] && return
  d=$(mktemp -d)
  prompt="Use sua ferramenta de geração de imagem (image_gen) para criar UMA imagem e salve como arte.png neste diretório. Não crie nem edite nenhum outro arquivo.
Cena: ${P[$k]}
Estilo: $ESTILO
Ao terminar, responda só com o caminho do arquivo e o tamanho em pixels."
  (cd $d && timeout 900 codex exec --skip-git-repo-check --dangerously-bypass-approvals-and-sandbox "$prompt" < /dev/null > $L/$k.log 2>&1 || true)
  if [ -s $d/arte.png ]; then cp $d/arte.png $R/gera/$k.png; echo "$k OK"; else echo "$k FALHOU"; fi
  rm -rf $d
}

banners &
capa &
for k in "${!P[@]}"; do perfil $k & done
wait; echo FIM_IMAGENS
