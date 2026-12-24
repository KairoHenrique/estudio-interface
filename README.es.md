<p align="center"><a href="README.md">🇧🇷 Português</a> · <a href="README.en.md">🇺🇸 English</a> · <b>🇪🇸 Español</b></p>

# Estudio de interfaz

Índice de lo que está instalado en Cursor para diseñar y construir interfaces. Aplica en todos los proyectos. Este archivo es la guía: cuándo usar cada cosa y la frase para pedirlo en el chat.

No hay claves de API aquí. La clave de Stitch se queda solo en tu máquina: `%USERPROFILE%\.cursor\mcp.json` en Windows y `~/.cursor/mcp.json` en Linux. Ambos sistemas necesitan Node.js 18 o superior.

## Reinstalar

En la raíz de este repositorio.

Windows:

```powershell
powershell -ExecutionPolicy Bypass -File .\restore.ps1
```

Linux:

```bash
chmod +x ./restore.sh
./restore.sh
```

Ambos comandos reinstalan las 68 skills de los 11 repositorios de abajo, enlazan las carpetas que lee Cursor y copian la skill local `ui-studio`. Abre un chat nuevo después.

Para traer la versión más reciente de cada repositorio, en Windows o en Linux:

```bash
npx skills update -g
```

`catalog.json` guarda el repositorio y el commit de cada skill, tal como estaba el 6 de diciembre de 2026. `stack.json` lista las bibliotecas. `skills/ui-studio` es la skill local que elige el resto cuando no mencionas el nombre.

## Cómo pedirlo

Abre el proyecto, abre un chat nuevo y escribe la petición con el nombre de la skill. Si no mencionas el nombre, `ui-studio` elige. Mencionarlo hace que el resultado sea más preciso.

## Cuándo usar

| Momento | Usa esto |
|---|---|
| Página nueva, sitio o landing | Hallmark y Taste. Hallmark elige el aspecto visual. Taste se encarga de la composición, la fotografía y la revisión en el navegador. |
| Paleta, fuentes y reglas del producto | UI/UX Pro Max, antes de diseñar varias pantallas. |
| Construir botones, formularios, dashboard | Tailwind, shadcn/ui, Lucide y Motion. La skill `ui-styling` la acompaña. |
| La pantalla ya existe y es genérica | Impeccable. Para un informe con prioridades, Better Interface. |
| Un solo problema: texto, color, sombra, foco del teclado | Better Typography, Better Colors, Better UI, Better Layout, Better Writing o Better Accessibility. |
| Animación, gesto, algo que se traba o salto de layout | Ask Emil. Señala la skill de movimiento adecuada. |
| Presentación o pitch | Frontend Slides. |
| Diagrama de una idea | Diagram Design. |
| Diagrama del código de este repositorio | Archify. Para un pull request, Archify PR. |
| Banner de red social o anuncio | Banner Design. |
| Landing 3D que acompaña el scroll | Scroll World. Gasta créditos de video. Confirma antes de generar. |
| Diseñar la pantalla en un estudio visual | Google Stitch. Gratuito, con cuota diaria. |
| Copiar la estructura de un sitio existente | Proyecto separado, AI Website Cloner. No ejecutes esto dentro de otro repositorio. |
| Prototipo visual antes del código | Penpot, en https://design.penpot.app |

## Frases listas

Reemplaza lo que está entre corchetes.

Página nueva:

```text
Crea la landing de [marca] con hallmark y taste. El público es [quién]. El tono es [cómo habla]. La página necesita explicar [qué] y terminar en un botón de [acción].
```

Design system:

```text
Arma paleta, fuentes y reglas de esta interfaz con ui-ux-pro-max. El producto es [tipo]. El clima es [calmo, técnico, editorial].
```

Construir la pantalla:

```text
Construye [la pantalla] con Tailwind, shadcn/ui, Lucide y Motion. Sigue el design system que acabamos de definir.
```

Revisar:

```text
Revisa esta página con impeccable y aplica las correcciones.
```

```text
Haz un informe de esta pantalla con better-interface, del problema más grave al menor.
```

Ajuste puntual:

```text
Ajusta la tipografía de esta página con better-typography.
```

```text
Revisa el contraste y los tokens de color con better-colors.
```

```text
Da acabado a esta pantalla con better-ui.
```

```text
Reorganiza la agrupación y la alineación con better-layout.
```

```text
Reescribe etiquetas, errores y estado vacío con better-writing.
```

```text
Corrige foco, nombres accesibles y formulario con better-accessibility.
```

Movimiento:

```text
Anima [el elemento] con ask-emil. Quiero que la entrada sea corta y que se pueda interrumpir.
```

| Cuándo | Skill |
|---|---|
| Animar un componente desde cero | `animate` |
| Varios elementos entrando juntos | `choreograph` |
| Arrastrar, swipe, cajón, deslizar para actualizar | `gestures` |
| Acabado de hover, press y popover | `emil-design-eng` |
| Animación trabándose | `animation-performance` |
| Contenido saltando cuando carga la página | `fix-layout-shift` |
| Demasiada animación | `remove-animations` |
| Dónde aún falta movimiento | `find-animation-opportunities` |
| Sitio en el móvil, toque, notch, zoom del input | `mobile-native` |
| App en React Native o Expo | `animate-expo` |
| Toast con Sonner | `ask-sonner` |
| Estilo visual tipo Apple | `apple-design` |
| No sé el nombre del efecto | `animation-vocabulary` |

Diapositivas:

```text
Arma una presentación de [N] diapositivas sobre [tema] con frontend-slides. El público es [quién].
```

Diagrama de una idea:

```text
Dibuja el flujo de [proceso] con diagram-design.
```

Diagrama del código:

```text
Explica la arquitectura de este repositorio con archify.
```

```text
Muestra lo que cambió este pull request, con archify-pr.
```

Banner:

```text
Crea un banner de [plataforma] para [campaña] con banner-design.
```

Landing 3D:

```text
Haz una landing scroll-world de [marca]. Las escenas son [lista]. Confirma el costo antes de generar los videos.
```

Dashboard con la pila estándar:

```text
Construye el dashboard con la pila estándar. Gráficos con Recharts, avisos con Sonner, y al final revisa la página con Playwright.
```

Stitch:

```text
Crea en Stitch una pantalla de [qué]. Cuando quede bien, trae el HTML a este proyecto.
```

## La pila de código

Estas bibliotecas entran al proyecto a la hora de construir la interfaz. Pídelo "con la pila estándar".

| Biblioteca | Cuándo entra | Origen |
|---|---|---|
| Tailwind CSS | Layout, espacio, color y responsivo | https://github.com/tailwindlabs/tailwindcss |
| shadcn/ui | Botón, diálogo, menú, formulario y tabla. El código queda en el proyecto | https://github.com/shadcn-ui/ui |
| Radix UI | Base de shadcn. Teclado, foco y diálogo. No lo instales encima si shadcn ya cubre el componente | https://github.com/radix-ui/primitives |
| Lucide | Iconos de línea | https://github.com/lucide-icons/lucide |
| Motion | Animación en la web | https://github.com/motiondivision/motion |
| Sonner | Aviso rápido: guardado, error, enviando | https://github.com/emilkowalski/sonner |
| Magic UI | Brillo, tarjeta y hero de sitio institucional | https://github.com/magicuidesign/magicui |
| Floating UI | Menú y globo que no pueden salirse de la pantalla, cuando Radix no posiciona el overlay | https://github.com/floating-ui/floating-ui |
| dnd-kit | Arrastrar para reordenar lista o tablero | https://github.com/clauderic/dnd-kit |
| Recharts | Gráfico en dashboard | https://github.com/recharts/recharts |
| Storybook | Ver cada componente aislado, en varios estados | https://github.com/storybookjs/storybook |
| Playwright | Abrir el navegador y revisar layout y clics | https://github.com/microsoft/playwright |

Penpot es la app para diseñar el prototipo antes de programar: https://design.penpot.app

## De dónde vienen las skills

| Origen | Skills |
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
| https://github.com/google-labs-code/stitch-skills | `stitch-generate-design`, `stitch-loop`, `design-md`, `stitch-extract-design-md`, `stitch-react-components` y las demás skills `stitch-*` |
| `skills/ui-studio` en este repositorio | `ui-studio` |

Otras skills que ya vienen en esos repositorios:

| Pide | Cuándo |
|---|---|
| `variant` / `prototype` | Ver varias versiones de un componente y elegir una. |
| `break-ui` / `break` | Estresar la pantalla con nombre largo, campo vacío, número enorme y emoji. |
| `state-machine` | Ver todos los estados de un componente en una sola página. |
| `build-design` | Construir la interfaz a partir de un archivo de Figma o de una imagen. |
| `explain-interface` | Explicar cómo se hizo un sitio o un efecto, a partir de la URL o de una captura. |
| `interface-review` | Revisar qué rompió una rama o un pull request en la interfaz. |
| `pick-ui-library` | Elegir la biblioteca adecuada para toast, gráfico, drag o menú. |
| `learn-taste` | Convertir una corrección tuya en regla para el próximo trabajo. |
| `brand` / `design-system` | Voz de marca, tokens y especificación de componente. |
| `shadcn-ui` | Instalar y ajustar componentes shadcn. |

## Google Stitch

Stitch genera la pantalla en un estudio visual y devuelve HTML. La cuenta es gratuita, con un saldo de créditos que se reinicia todos los días. Generar o editar una pantalla gasta créditos. Listar proyectos y descargar HTML no gasta.

Para conectarlo en otra máquina, crea la clave en https://stitch.withgoogle.com (Settings, API Keys). La clave empieza con `AQ`. Colócala en el `mcp.json` de Cursor (`%USERPROFILE%\.cursor\mcp.json` en Windows, `~/.cursor/mcp.json` en Linux), en el formato de `stitch.mcp.example.json`, y actualiza el MCP en Cursor.

## Copiar un sitio

Crea un proyecto nuevo a partir de https://github.com/JCodesMore/ai-website-cloner-template. Dentro de él:

```text
/clone-website https://o-site.com
```

El agente necesita tener el navegador activado.

## Precaución

Las skills se ejecutan con los mismos permisos que el agente. Hallmark puede descargar imágenes externas y registrar un hook de revisión. Scroll World gasta créditos de video. Stitch gasta el saldo diario gratuito al generar una pantalla.
