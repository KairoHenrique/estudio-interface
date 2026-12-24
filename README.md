<p align="center"><b>🇧🇷 Português</b> · <a href="README.en.md">🇺🇸 English</a> · <a href="README.es.md">🇪🇸 Español</a></p>

# Estúdio de interface

Índice do que está instalado no Cursor para desenhar e construir interface. Vale em todos os projetos. Este arquivo é o guia: quando usar cada coisa e a frase para pedir no chat.

Não há chave de API aqui. A chave do Stitch fica só na sua máquina: `%USERPROFILE%\.cursor\mcp.json` no Windows e `~/.cursor/mcp.json` no Linux. Os dois sistemas precisam do Node.js 18 ou mais novo.

## Reinstalar

Na raiz deste repositório.

Windows:

```powershell
powershell -ExecutionPolicy Bypass -File .\restore.ps1
```

Linux:

```bash
chmod +x ./restore.sh
./restore.sh
```

Os dois comandos instalam de novo as 68 skills dos 11 repositórios abaixo, ligam as pastas que o Cursor lê e copiam a skill local `ui-studio`. Abra um chat novo depois.

Para trazer a versão mais recente de cada repositório, no Windows ou no Linux:

```bash
npx skills update -g
```

`catalog.json` guarda o repositório e o commit de cada skill, do jeito que estava em 6 de dezembro de 2026. `stack.json` lista as bibliotecas. `skills/ui-studio` é a skill local que escolhe o restante quando você não cita o nome.

## Como pedir

Abre o projeto, abre um chat novo e escreve o pedido com o nome da skill. Se não citar o nome, `ui-studio` escolhe. Citar deixa o resultado mais preciso.

## Quando usar

| Momento | Usa isto |
|---|---|
| Página nova, site ou landing | Hallmark e Taste. Hallmark escolhe o visual. Taste cuida da composição, da foto e da revisão no navegador. |
| Paleta, fontes e regras do produto | UI/UX Pro Max, antes de desenhar várias telas. |
| Construir botões, formulários, dashboard | Tailwind, shadcn/ui, Lucide e Motion. A skill `ui-styling` acompanha. |
| A tela já existe e está genérica | Impeccable. Para um relatório com prioridades, Better Interface. |
| Um problema só: texto, cor, sombra, foco do teclado | Better Typography, Better Colors, Better UI, Better Layout, Better Writing ou Better Accessibility. |
| Animação, gesto, coisa que trava ou pulo de layout | Ask Emil. Ele aponta a skill de movimento certa. |
| Apresentação ou pitch | Frontend Slides. |
| Diagrama de uma ideia | Diagram Design. |
| Diagrama do código deste repositório | Archify. Para um pull request, Archify PR. |
| Banner de rede social ou anúncio | Banner Design. |
| Landing 3D que acompanha o scroll | Scroll World. Gasta crédito de vídeo. Confirme antes de gerar. |
| Desenhar a tela num estúdio visual | Google Stitch. Gratuito, com cota diária. |
| Copiar a estrutura de um site existente | Projeto separado, AI Website Cloner. Não rode isso dentro de outro repositório. |
| Protótipo visual antes do código | Penpot, em https://design.penpot.app |

## Frases prontas

Troque o que está entre colchetes.

Página nova:

```text
Cria a landing da [marca] com hallmark e taste. O público é [quem]. O tom é [como fala]. A página precisa explicar [o quê] e terminar num botão de [ação].
```

Design system:

```text
Monta paleta, fontes e regras desta interface com ui-ux-pro-max. O produto é [tipo]. O clima é [calmo, técnico, editorial].
```

Construir a tela:

```text
Constrói [a tela] com Tailwind, shadcn/ui, Lucide e Motion. Segue o design system que acabamos de definir.
```

Revisar:

```text
Revisa esta página com impeccable e aplica as correções.
```

```text
Faz um relatório desta tela com better-interface, do problema mais grave ao menor.
```

Ajuste pontual:

```text
Ajusta a tipografia desta página com better-typography.
```

```text
Revisa o contraste e os tokens de cor com better-colors.
```

```text
Dá acabamento nesta tela com better-ui.
```

```text
Reorganiza o agrupamento e o alinhamento com better-layout.
```

```text
Reescreve rótulos, erros e estado vazio com better-writing.
```

```text
Corrige foco, nomes acessíveis e formulário com better-accessibility.
```

Movimento:

```text
Anima [o elemento] com ask-emil. Quero que a entrada seja curta e que dê para interromper.
```

| Quando | Skill |
|---|---|
| Animar um componente do zero | `animate` |
| Vários elementos entrando juntos | `choreograph` |
| Arrastar, swipe, gaveta, puxar para atualizar | `gestures` |
| Acabamento de hover, press e popover | `emil-design-eng` |
| Animação travando | `animation-performance` |
| Conteúdo pulando quando a página carrega | `fix-layout-shift` |
| Animação demais | `remove-animations` |
| Onde ainda falta movimento | `find-animation-opportunities` |
| Site no celular, toque, notch, zoom do input | `mobile-native` |
| App em React Native ou Expo | `animate-expo` |
| Toast com Sonner | `ask-sonner` |
| Visual no estilo Apple | `apple-design` |
| Não sei o nome do efeito | `animation-vocabulary` |

Slides:

```text
Monta uma apresentação de [N] slides sobre [tema] com frontend-slides. O público é [quem].
```

Diagrama de uma ideia:

```text
Desenha o fluxo de [processo] com diagram-design.
```

Diagrama do código:

```text
Explica a arquitetura deste repositório com archify.
```

```text
Mostra o que este pull request mudou, com archify-pr.
```

Banner:

```text
Cria um banner de [plataforma] para [campanha] com banner-design.
```

Landing 3D:

```text
Faz uma landing scroll-world da [marca]. As cenas são [lista]. Confirma o custo antes de gerar os vídeos.
```

Dashboard com a pilha padrão:

```text
Constrói o dashboard com a pilha padrão. Gráficos com Recharts, avisos com Sonner, e no fim confere a página com Playwright.
```

Stitch:

```text
Cria no Stitch uma tela de [o quê]. Quando ficar boa, traz o HTML para este projeto.
```

## A pilha de código

Estas bibliotecas entram no projeto na hora de construir a interface. Peça “com a pilha padrão”.

| Biblioteca | Quando entra | Origem |
|---|---|---|
| Tailwind CSS | Layout, espaço, cor e responsivo | https://github.com/tailwindlabs/tailwindcss |
| shadcn/ui | Botão, diálogo, menu, formulário e tabela. O código fica no projeto | https://github.com/shadcn-ui/ui |
| Radix UI | Base do shadcn. Teclado, foco e diálogo. Não instale por cima se o shadcn já cobre o componente | https://github.com/radix-ui/primitives |
| Lucide | Ícones de linha | https://github.com/lucide-icons/lucide |
| Motion | Animação na web | https://github.com/motiondivision/motion |
| Sonner | Aviso rápido: salvo, erro, enviando | https://github.com/emilkowalski/sonner |
| Magic UI | Brilho, card e hero de site institucional | https://github.com/magicuidesign/magicui |
| Floating UI | Menu e balão que não podem sair da tela, quando o Radix não posiciona o overlay | https://github.com/floating-ui/floating-ui |
| dnd-kit | Arrastar para reordenar lista ou quadro | https://github.com/clauderic/dnd-kit |
| Recharts | Gráfico em dashboard | https://github.com/recharts/recharts |
| Storybook | Ver cada componente isolado, em vários estados | https://github.com/storybookjs/storybook |
| Playwright | Abrir o navegador e conferir layout e clique | https://github.com/microsoft/playwright |

Penpot é o app para desenhar o protótipo antes de codar: https://design.penpot.app

## De onde vêm as skills

| Origem | Skills |
|---|---|
| https://github.com/Nutlope/hallmark | `hallmark` |
| https://github.com/Leonxlnx/taste-skill | `design-taste-frontend` |
| https://github.com/nextlevelbuilder/ui-ux-pro-max-skill | `ui-ux-pro-max`, `ui-styling`, `design`, `design-system`, `brand`, `banner-design`, `slides` |
| https://github.com/pbakaus/impeccable | `impeccable` |
| https://github.com/jakubkrehel/skills | `better-interface`, `better-ui`, `better-motion`, `better-typography`, `better-colors`, `better-accessibility`, `better-layout`, `better-writing`, `build-design`, `explain-interface`, `interface-review`, `state-machine`, `variant`, `break`, `afk`, `upskill` |
| https://github.com/emilkowalski/skills | `ask-emil`, `animate`, `animate-expo`, `animation-performance`, `animation-vocabulary`, `apple-design`, `ask-sonner`, `break-ui`, `choreograph`, `emil-design-eng`, `find-animation-opportunities`, `fix-layout-shift`, `gestures`, `improve-animations`, `learn-taste`, `mobile-native`, `pick-ui-library`, `prototype`, `remove-animations`, `review-animations`, `write-swift` |
| https://github.com/zarazhangrui/frontend-slides | `frontend-slides` |
| https://github.com/cathrynlavery/diagram-design | `diagram-design` |
| https://github.com/tt-a1i/archify | `archify`, `archify-pr` |
| https://github.com/oso95/scroll-world | `scroll-world` |
| https://github.com/google-labs-code/stitch-skills | `stitch-generate-design`, `stitch-loop`, `design-md`, `stitch-extract-design-md`, `stitch-react-components` e as demais skills `stitch-*` |
| `skills/ui-studio` neste repositório | `ui-studio` |

Outras skills que já vêm nesses repositórios:

| Peça | Quando |
|---|---|
| `variant` / `prototype` | Ver várias versões de um componente e escolher uma. |
| `break-ui` / `break` | Estressar a tela com nome longo, campo vazio, número enorme e emoji. |
| `state-machine` | Ver todos os estados de um componente numa página só. |
| `build-design` | Construir a interface a partir de um arquivo do Figma ou de uma imagem. |
| `explain-interface` | Explicar como um site ou um efeito foi feito, a partir da URL ou de um print. |
| `interface-review` | Revisar o que um branch ou um pull request quebrou na interface. |
| `pick-ui-library` | Escolher a biblioteca certa para toast, gráfico, drag ou menu. |
| `learn-taste` | Transformar uma correção sua em regra para o próximo trabalho. |
| `brand` / `design-system` | Voz da marca, tokens e especificação de componente. |
| `shadcn-ui` | Instalar e ajustar componentes shadcn. |

## Google Stitch

O Stitch gera a tela num estúdio visual e devolve HTML. A conta é gratuita, com um saldo de créditos que zera todo dia. Gerar ou editar uma tela gasta crédito. Listar projeto e baixar HTML não gasta.

Para ligar em outra máquina, crie a chave em https://stitch.withgoogle.com (Settings, API Keys). A chave começa com `AQ`. Coloque no `mcp.json` do Cursor (`%USERPROFILE%\.cursor\mcp.json` no Windows, `~/.cursor/mcp.json` no Linux), no formato de `stitch.mcp.example.json`, e atualize o MCP no Cursor.

## Copiar um site

Peça um projeto novo a partir de https://github.com/JCodesMore/ai-website-cloner-template. Dentro dele:

```text
/clone-website https://o-site.com
```

O agente precisa de navegador ligado.

## Cuidado

As skills rodam com a mesma permissão do agente. O Hallmark pode baixar imagens externas e registrar um hook de revisão. O Scroll World gasta crédito de vídeo. O Stitch gasta o saldo diário gratuito ao gerar tela.
