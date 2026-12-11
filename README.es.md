# Tesla 2027 — la visión

[![Tesla 2027 — el plan de Musk: robot, auto y chip](capa/capa.png)](https://linnoff88-dev.github.io/arckhe-tesla-2027/guia/es/)

**🇧🇷 [Português](README.md) · 🇺🇸 [English](README.en.md) · 🇪🇸 [Español](README.es.md)**

🎬 Videos del proyecto (en portugués)

- El calendario de las promesas de Tesla · [Ver el Short](https://www.youtube.com/shorts/wBgGGL4U2mE)
- Terafab y los chips de Tesla · [Ver el Short](https://www.youtube.com/shorts/W3Tob8Eef6Y)
- Autos sin conductor: ¿qué es ya una realidad? · [Ver el Short](https://www.youtube.com/shorts/EBUrjR-Nmiw)
- La promesa de dormir en el auto · [Ver el Short](https://www.youtube.com/shorts/M8XsY96G_gM)

## Qué es

Una página gratuita de ARCKHÉ AI que resume, en lenguaje sencillo, el plan que Elon Musk presentó para Tesla hasta finales de 2027, en la junta anual de accionistas de 2026 (video del 04/12/2026). Son tres frentes: el auto que se maneja solo, el robot Optimus y la fábrica de chips con energía solar. La página separa lo que ya es real de lo que todavía es promesa y te ayuda a pensar en qué cambia esto en tu trabajo. No necesitas instalar nada: solo leer.

## 📖 Guía

Página completa (línea de tiempo, real × promesa, preguntas, pedido para tu IA): **https://linnoff88-dev.github.io/arckhe-tesla-2027/guia/es/**

## Llévalo a tu vida

Pega esto en la IA que ya usas (ChatGPT, Claude, Gemini):

> Lee la página https://linnoff88-dev.github.io/arckhe-tesla-2027/guia/es/ (el plan de Tesla para 2027 que Elon Musk presentó en diciembre de 2026: auto que se maneja solo, robot Optimus, fábrica de chips). Después pregúntame cuál es mi trabajo y mi rutina. Dime, en lenguaje sencillo y en español: 1) qué tareas de mi trabajo pueden hacer un auto autónomo, un robot o la IA antes de finales de 2027, separando lo que ya es real de lo que todavía es promesa; 2) qué sigue necesitándome a mí; 3) tres cosas prácticas que puedo aprender en los próximos 30 días para trabajar junto con estas máquinas, con un primer paso para cada una. No exageres ni me asustes: trata cada fecha como meta, no como certeza.

## Tres visiones ARCKHÉ AI

- **Roadmap (esta página):** qué entender sobre el plan y en qué orden (línea de tiempo).
- **Playbook:** no aplica. No hay sistema que construir: es una visión de futuro.
- **Kit:** no aplica. No hay nada que instalar ni ejecutar.

## De dónde vienen los números

Todos los números están en [`FATOS.md`](FATOS.md) (en portugués), cada uno con el minuto de la charla o la diapositiva del evento. Son números y metas de la propia Tesla, dichos en el escenario: no están auditados ni garantizados. Las imágenes del robot, de la obra y de la diapositiva son cuadros sin rostros de videos exhibidos en el evento; el banner, la portada y las fotos de los perfiles fueron generados por IA.

---

## Instalación técnica

No hay instalación. Es una página estática, sin build:

- `guia/index.html` (PT), `guia/en/index.html`, `guia/es/index.html`: HTML, CSS y JS en el mismo archivo.
- `guia/assets/`: imágenes (banners por idioma, foto de la parte superior, perfiles y cuadros del evento).
- `capa/capa.png`: portada del catálogo del portal ARCKHÉ AI.
- `.github/workflows/pages.yml`: publica en GitHub Pages mediante Actions en cada push a `main`.

Para verla localmente: abre `guia/index.html` en el navegador.

## El proceso, de principio a fin

| # | Paso | Comando | Quién |
|---|---|---|---|
| 1 | Descargar la charla y los subtítulos | `python3 ~/projetos/inemavox/baixar_v1.py --url <URL> --outdir <out>/src` | ⚙️ |
| 2 | Verificar cada número en la charla y en las diapositivas | `FATOS.md` (escrito a mano a partir de la transcripción) | 🧠 |
| 3 | Generar portada, banners y perfiles | `bash gera/imagens.sh` (Codex image_gen con la suscripción) | ⚙️ |
| 4 | Escribir la página PT | `guia/index.html` (patrón guía v2) | 🤖 |
| 5 | Traducir a EN y ES | `arckhe-traduz` (traductor central) | ⚙️ |
| 6 | Verificar y revisar | `python3 ~/projetos/wifi/scripts/pronto-para-revisar.py .` + revisor independiente | 🤖 |
| 7 | Publicar | `git push` (Pages publica mediante Actions) | ⚙️ |
| 8 | Tarjeta en el portal | skill `atualiza-portal` | 🤖 |
| 9 | Videos | el explicativo y los shorts entran en la sección Videos cuando se publiquen | 🧠 |

---

Gratis en [arckhe](https://linnoff88-dev.github.io/arckhe-tesla-2027), directo en internet.
