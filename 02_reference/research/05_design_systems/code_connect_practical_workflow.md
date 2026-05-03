# Code Connect: practical workflow для shadcn/ui + Radix + Tailwind (snapshot 2026-05)

## TL;DR

Figma Code Connect — bridge между Figma components и реальным кодом. Без него: AI agents (Cursor / Claude Code / Copilot) генерируют generic React, который не matches your component library. С ним: AI знает «Button в Figma» = `import { Button } from '@/components/ui/button'` с правильными variants. **Setup для shadcn/ui + Radix + Tailwind проекта (~30 min):** (1) `npm install -g @figma/code-connect@latest` (1.4.4 latest); (2) `figma.config.json` + `tsconfig.json` updates; (3) `figma connect create` interactive wizard или ручной .figma.ts file per component; (4) `figma connect publish` после ревью. **Файлы:** `Button.figma.ts` живёт alongside `button.tsx` (same folder). **API:** `figma.connect(figmaUrl, { props: {...}, example: ({...}) => <Component /> })`. **Helpers:** `figma.string()`, `figma.boolean()`, `figma.enum()`, `figma.children()`, `figma.instance()`. **Common pitfalls (5 главных):** (a) variant naming mismatch Figma ↔ code; (b) layer naming inconsistent across variants → use `figma.children('*')`; (c) nodeId format `1234-5678` → должно быть `1234:5678`; (d) string concatenation на snippets вместо array structure; (e) MCP server не настроен → AI игнорирует Code Connect mappings. **Figma MCP server (apr 2026):** beta доступен на Dev/Full seats, нужен для AI agents leverage Code Connect. Code Connect 1.4.4 (apr 2026) добавил `--force` flag для overwrite UI-created mappings.

---

## 1. Зачем Code Connect нужен в 2026

### 1.1 Без Code Connect

```
Designer создал Figma Button с variant=primary, size=lg
       │
       ▼
Engineer открывает Cursor / Claude Code, говорит:
"Implement this button"
       │
       ▼
AI генерирует:
  <button className="bg-blue-500 px-4 py-2 rounded">Click</button>
       │
       ▼
Но в codebase уже есть:
  import { Button } from '@/components/ui/button'
  <Button variant="default" size="lg">Click</Button>
       │
       ▼
Inconsistency, manual rework, design system fragmentation
```

### 1.2 С Code Connect

```
Designer создал Figma Button с variant=primary, size=lg
       │
       ▼
Code Connect mapping (Button.figma.ts):
  figma.connect(figmaUrl, {
    props: {
      variant: figma.enum('Variant', { Primary: 'default', ... }),
      size: figma.enum('Size', { Large: 'lg', ... }),
      label: figma.string('Label'),
    },
    example: ({ variant, size, label }) => 
      <Button variant={variant} size={size}>{label}</Button>
  })
       │
       ▼
Engineer в Cursor / Claude Code, AI знает mapping:
       │
       ▼
AI генерирует точно:
  import { Button } from '@/components/ui/button'
  <Button variant="default" size="lg">Click</Button>
```

### 1.3 Кто это использует на 2026

- **Spotify Encore** — Code Connect + MCP server (см. `./spotify_encore_mcp_first_ds.md`)
- **Linear** — внутренние компоненты (см. `../11_practice_workflow/linear_design_culture.md`)
- **Microsoft Fluent 2** — public Code Connect coverage
- **Atlassian** — частичное покрытие (см. `./atlassian_design_system.md`)
- **shadcn/ui** через third-party kits: shadcncraft, shadcndesign

---

## 2. Versions / current state apr 2026

### 2.1 Code Connect package

| Aspect | Status apr 2026 |
|--------|-----------------|
| Latest version | **1.4.4** (released ~apr 2026) |
| Package | `@figma/code-connect` (npm) |
| Frameworks supported | React, React Native, HTML/Web Components, Swift (iOS), Compose (Android) |
| TS support | First-class (preferred) |
| License | Commercial (Figma Org / Enterprise plan required для publish) |

**1.4.4 changes:**
- Bumped Lodash 4.17 → 4.18 (CVE-2021-23337 fix)
- Storybook discovery: `.stories.ts/.jsx/.js` files now picked up (previously only `.stories.tsx`)
- `--exit-on-unreadable-files` flag respected for `.figma.ts/.js`
- `--force` flag for `figma connect publish` — overwrites existing UI-created mappings (previously failed silently)

### 2.2 Figma MCP server

| Aspect | Status apr 2026 |
|--------|-----------------|
| Status | **Beta** (limited GA) |
| Access | Dev / Full Figma seats (~$15-45 / user / month) |
| Clients supported | Cursor, Claude Code, Copilot in VS Code, Windsurf |
| Capabilities | Code generation, screenshots, variable definitions, Code Connect awareness |
| Setup | Figma plugin (включает MCP settings + Agent Skills) |
| Roadmap | Future: standalone MCP без desktop app, deeper codebase integration |

### 2.3 Compatible с

- **Tailwind CSS v3 / v4** (v4 default OKLCH palette — recommended)
- **shadcn/ui** (Radix primitives + Tailwind composition)
- **Radix UI primitives**
- **CVA (class-variance-authority)** — typical in shadcn/ui для variants

---

## 3. Setup пошагово для shadcn/ui + Tailwind project

### 3.1 Prerequisites

```bash
# Verify versions
node --version       # 18.0.0+
npm --version        # 9+
ls -la components/ui # должно быть shadcn/ui components installed
```

Если shadcn/ui ещё не установлен:
```bash
npx shadcn@latest init
npx shadcn@latest add button input dialog card  # минимум для тестирования
```

### 3.2 Install Code Connect

```bash
# Globally — для CLI команд figma connect
npm install -g @figma/code-connect@latest

# Или dev dependency в проекте (recommended для team)
npm install --save-dev @figma/code-connect

# Verify
npx figma --version  # должно показать 1.4.4 или новее
```

### 3.3 Получить Figma Personal Access Token

1. Открыть https://www.figma.com/settings → раздел «Personal access tokens»
2. Generate new token с scopes:
   - **Code Connect: Write** (для publish)
   - **File content: Read** (для read components)
3. Скопировать токен (показывается один раз)
4. Сохранить в shell:

```bash
# В .zshrc / .bashrc
export FIGMA_ACCESS_TOKEN="figd_..."

# Или в локальном .env
echo "FIGMA_ACCESS_TOKEN=figd_..." >> .env.local
echo ".env.local" >> .gitignore  # на всякий случай
```

### 3.4 Configure project

**Создать `figma.config.json` в root проекта:**

```json
{
  "codeConnect": {
    "include": ["components/**/*.figma.ts", "components/**/*.figma.tsx"],
    "exclude": ["node_modules/**", ".next/**", "dist/**"],
    "label": "React",
    "language": "tsx",
    "parser": "react"
  }
}
```

**Update `tsconfig.json`:**

```json
{
  "compilerOptions": {
    "types": ["@figma/code-connect/figma-types"]
  }
}
```

Это даёт TypeScript autocomplete для `figma.connect()`, `figma.string()`, etc.

### 3.5 Создать первый mapping — Button

**Метод A: Interactive wizard (recommended на старте):**

```bash
npx figma connect create
```

Wizard спросит:
1. Figma URL (вставить URL компонента в Figma — `figma.com/file/.../?node-id=...`)
2. Code component path (например `components/ui/button.tsx`)
3. Component name (`Button`)
4. Auto-generates `Button.figma.ts` alongside

**Метод B: Manual file (для control):**

Создать `components/ui/button.figma.ts`:

```typescript
import figma from '@figma/code-connect'
import { Button } from './button'

figma.connect(
  Button,
  'https://www.figma.com/file/YOUR_FILE_KEY/?node-id=1234:5678',
  {
    props: {
      // String prop из Figma text layer
      label: figma.string('Label'),
      
      // Boolean prop из Figma variant
      disabled: figma.boolean('Disabled'),
      
      // Variant mapping — Figma names → code values
      variant: figma.enum('Variant', {
        Primary: 'default',
        Secondary: 'secondary',
        Outline: 'outline',
        Ghost: 'ghost',
        Destructive: 'destructive',
        Link: 'link',
      }),
      
      size: figma.enum('Size', {
        Default: 'default',
        Small: 'sm',
        Large: 'lg',
        Icon: 'icon',
      }),
      
      // Conditional icon — boolean что shows icon при true
      hasIcon: figma.boolean('Has Icon', {
        true: figma.instance('Icon'),
        false: undefined,
      }),
    },
    example: ({ label, disabled, variant, size, hasIcon }) => (
      <Button variant={variant} size={size} disabled={disabled}>
        {hasIcon}
        {label}
      </Button>
    ),
  }
)
```

### 3.6 Parse / validate

```bash
# Local validation без publishing
npx figma connect parse

# Output: errors / warnings без network calls
# Полезно перед commit
```

### 3.7 Publish

```bash
# Default — все .figma.ts files в include path
npx figma connect publish

# С explicit token (если не в env)
npx figma connect publish --token=figd_...

# Force overwrite existing UI-created mappings (1.4.4+)
npx figma connect publish --force

# Publish конкретный file
npx figma connect publish --include="components/ui/button.figma.ts"

# Dry run — show what would be published
npx figma connect publish --dry-run
```

### 3.8 Verify в Figma

1. Открыть Figma file в **Dev Mode**
2. Select Button component
3. В правой панели Inspector → Code section
4. Должен появиться your code snippet вместо generic CSS
5. Variant changes в design → snippet updates

---

## 4. .figma.ts file structure глубоко

### 4.1 Минимальный template

```typescript
import figma from '@figma/code-connect'
import { ComponentName } from './path/to/component'

figma.connect(ComponentName, 'https://www.figma.com/file/.../?node-id=...', {
  props: {
    // mappings
  },
  example: (props) => <ComponentName />,
})
```

### 4.2 Все helper functions

#### `figma.string(figmaPropertyName)`
```typescript
// Figma text content / string property → string value
label: figma.string('Label')
// usage: <Button>{label}</Button>
```

#### `figma.boolean(figmaPropertyName, optionalMapping)`
```typescript
// Простой boolean
disabled: figma.boolean('Disabled')
// → true / false

// Conditional rendering
icon: figma.boolean('Has Icon', {
  true: <Icon />,
  false: undefined,
})

// Conditional с component
arrow: figma.boolean('Show Arrow', {
  true: figma.instance('Arrow Icon'),
  false: null,
})
```

#### `figma.enum(figmaVariantName, mappingObject)`
```typescript
// Map Figma variant strings → code values
variant: figma.enum('Variant', {
  Primary: 'default',           // Figma "Primary" → code "default"
  Secondary: 'secondary',
  'With Icon': 'with-icon',     // Quote если space или special chars
})

// С React components
state: figma.enum('State', {
  Default: <DefaultState />,
  Loading: <LoadingState />,
  Error: <ErrorState />,
})
```

#### `figma.instance(layerName)`
```typescript
// Reference на nested instance
icon: figma.instance('Icon')
// usage: <Button icon={icon} />
```

#### `figma.children(layerNameOrPattern)`
```typescript
// Single child by name
icon: figma.children('Icon')

// Wildcard — все children matching pattern
items: figma.children('Tab*')   // matches "Tab 1", "Tab 2", "Tab Active"

// All children
content: figma.children('*')
```

**Important:** `figma.children('*')` — workaround для variant inconsistency (см. § 6.2).

#### `figma.nestedProps(layerName, props)` (advanced)
```typescript
// Map props from a specific nested instance
button: figma.nestedProps('CTA Button', {
  variant: figma.enum('Variant', { Primary: 'default', Secondary: 'secondary' }),
  label: figma.string('Label'),
})
```

#### `figma.className(['class1', 'class2'])`
```typescript
// Conditional Tailwind classes based on Figma variants
className: figma.className([
  'base-class',
  figma.enum('Size', {
    Small: 'text-sm py-1',
    Large: 'text-lg py-3',
  }),
  figma.boolean('Disabled', {
    true: 'opacity-50',
    false: '',
  }),
])
```

### 4.3 Variant restrictions — multiple connections для one component

Когда один Figma component map'ится к разным code components в зависимости от variant:

```typescript
// Connection 1: Только когда Variant=Primary
figma.connect(PrimaryButton, figmaUrl, {
  variant: { Variant: 'Primary' },
  example: ({ label }) => <PrimaryButton>{label}</PrimaryButton>,
})

// Connection 2: Только когда Variant=Icon
figma.connect(IconButton, figmaUrl, {
  variant: { Variant: 'Icon' },
  example: ({ icon }) => <IconButton icon={icon} />,
})

// Connection 3: Default (если variant не matched)
figma.connect(Button, figmaUrl, {
  example: ({ label }) => <Button>{label}</Button>,
})
```

### 4.4 Multiple variants restriction

```typescript
figma.connect(LoadingPrimaryButton, figmaUrl, {
  variant: { 
    Variant: 'Primary',
    State: 'Loading',
  },
  example: () => <LoadingPrimaryButton />,
})
```

---

## 5. Practical workflow per component type

### 5.1 Button (shadcn/ui)

```typescript
// components/ui/button.figma.ts
import figma from '@figma/code-connect'
import { Button } from './button'
import { Loader2 } from 'lucide-react'

figma.connect(Button, 'https://www.figma.com/file/FILE_KEY/?node-id=1:2', {
  props: {
    label: figma.string('Label'),
    variant: figma.enum('Variant', {
      Primary: 'default',
      Secondary: 'secondary',
      Outline: 'outline',
      Ghost: 'ghost',
      Link: 'link',
      Destructive: 'destructive',
    }),
    size: figma.enum('Size', {
      Default: 'default',
      Small: 'sm',
      Large: 'lg',
      Icon: 'icon',
    }),
    disabled: figma.boolean('Disabled'),
    loading: figma.boolean('Loading'),
    icon: figma.boolean('Has Icon', {
      true: figma.instance('Icon'),
      false: undefined,
    }),
  },
  example: ({ label, variant, size, disabled, loading, icon }) => (
    <Button variant={variant} size={size} disabled={disabled || loading}>
      {loading ? <Loader2 className="animate-spin" /> : icon}
      {label}
    </Button>
  ),
})
```

### 5.2 Dialog (shadcn/ui + Radix)

```typescript
// components/ui/dialog.figma.ts
import figma from '@figma/code-connect'
import {
  Dialog,
  DialogContent,
  DialogHeader,
  DialogTitle,
  DialogDescription,
  DialogFooter,
} from './dialog'

figma.connect(Dialog, 'https://www.figma.com/file/FILE_KEY/?node-id=3:4', {
  props: {
    title: figma.string('Title'),
    description: figma.string('Description'),
    footer: figma.children('Footer'),
    showFooter: figma.boolean('Has Footer'),
  },
  example: ({ title, description, footer, showFooter }) => (
    <Dialog>
      <DialogContent>
        <DialogHeader>
          <DialogTitle>{title}</DialogTitle>
          <DialogDescription>{description}</DialogDescription>
        </DialogHeader>
        {showFooter && <DialogFooter>{footer}</DialogFooter>}
      </DialogContent>
    </Dialog>
  ),
})
```

### 5.3 Card composite

```typescript
// components/ui/card.figma.ts
import figma from '@figma/code-connect'
import { Card, CardHeader, CardTitle, CardContent, CardFooter } from './card'

figma.connect(Card, 'https://www.figma.com/file/FILE_KEY/?node-id=5:6', {
  props: {
    title: figma.string('Title'),
    content: figma.children('Content'),
    footer: figma.children('Footer'),
    hasFooter: figma.boolean('Has Footer'),
  },
  example: ({ title, content, footer, hasFooter }) => (
    <Card>
      <CardHeader>
        <CardTitle>{title}</CardTitle>
      </CardHeader>
      <CardContent>{content}</CardContent>
      {hasFooter && <CardFooter>{footer}</CardFooter>}
    </Card>
  ),
})
```

### 5.4 Form Input

```typescript
// components/ui/input.figma.ts
import figma from '@figma/code-connect'
import { Input } from './input'
import { Label } from './label'

figma.connect(Input, 'https://www.figma.com/file/FILE_KEY/?node-id=7:8', {
  props: {
    label: figma.string('Label'),
    placeholder: figma.string('Placeholder'),
    helperText: figma.string('Helper Text'),
    type: figma.enum('Type', {
      Text: 'text',
      Email: 'email',
      Password: 'password',
      Number: 'number',
    }),
    state: figma.enum('State', {
      Default: 'default',
      Error: 'error',
      Disabled: 'disabled',
    }),
    showHelper: figma.boolean('Show Helper'),
  },
  example: ({ label, placeholder, helperText, type, state, showHelper }) => (
    <div className="space-y-2">
      <Label>{label}</Label>
      <Input 
        type={type} 
        placeholder={placeholder}
        disabled={state === 'disabled'}
        aria-invalid={state === 'error'}
      />
      {showHelper && (
        <p className="text-sm text-muted-foreground">{helperText}</p>
      )}
    </div>
  ),
})
```

---

## 6. Common pitfalls — 5 главных

### 6.1 Variant naming mismatch

**Pitfall:** Figma variant called «Primary», code expects «default».

```typescript
// WRONG — implicit assumption that names match
variant: figma.enum('Variant', {
  Primary: 'Primary',   // code value не существует в Button props
})

// RIGHT — explicit mapping
variant: figma.enum('Variant', {
  Primary: 'default',   // Figma "Primary" → code "default"
})
```

**Detection:** `figma connect parse` warnings about unmapped values.

**Prevention:** при создании Figma component, document variant ↔ code mapping в component description.

### 6.2 Layer naming inconsistency across variants

**Pitfall:** Figma component «Button» has variants. В variant=Primary layer called «Icon», в variant=Secondary called «icon-svg».

```typescript
// WRONG — fails for variants where layer name differs
icon: figma.children('Icon')

// RIGHT — wildcard match
icon: figma.children('*')

// OR: ensure layer names identical в Figma (preferred)
```

**Detection:** «Layer not found» errors при switching variants in Dev Mode.

**Prevention:** в Figma — rename layers consistently через всех variants component set.

### 6.3 Node ID format

**Pitfall:** copy URL from browser address bar, get format `1234-5678`.

```typescript
// WRONG — hyphenated format
'https://www.figma.com/file/.../?node-id=1234-5678'

// RIGHT — colon-separated (Figma's internal format)
'https://www.figma.com/file/.../?node-id=1234:5678'
```

**Workaround:** Code Connect 1.3+ auto-converts hyphen → colon, but не всегда reliably. Convert manually для предсказуемости.

**Detection:** «Component not found» error при publish.

### 6.4 String concatenation на snippets

**Pitfall:** snippets are array under hood, string operations break them.

```typescript
// WRONG
example: ({ label }) => <Button>{'Click ' + label}</Button>

// RIGHT — let template handle interpolation
example: ({ label }) => <Button>Click {label}</Button>
```

**Detection:** generated code в Dev Mode broken / missing parts.

### 6.5 MCP server не настроен

**Pitfall:** Code Connect publishes successfully, но AI agents не используют mappings.

**Cause:** AI agent (Cursor/Claude Code) needs Figma MCP server connection. Mapping в Figma file ≠ mapping accessible to AI.

**Fix:**

1. **Cursor:** Settings → MCP Servers → Add Figma MCP server (через official Figma plugin)
2. **Claude Code:** `.mcp.json` в project root:
   ```json
   {
     "mcpServers": {
       "figma": {
         "command": "npx",
         "args": ["-y", "@figma/mcp-server"],
         "env": {
           "FIGMA_ACCESS_TOKEN": "figd_..."
         }
       }
     }
   }
   ```
3. **VS Code Copilot:** Figma plugin includes MCP setup

**Detection:** AI generates generic React despite Code Connect being published. Verify в Cursor settings что MCP server показан как «connected».

---

## 7. MCP integration deep dive

### 7.1 What MCP server provides

```
Without MCP:
  Cursor / Claude Code → can read .figma.ts files in repo
                       → но не видит Figma components themselves
                       → не знает variant values, structure, screenshots

With MCP:
  Cursor / Claude Code → reads .figma.ts (local)
                       → + queries MCP server for live Figma context
                       → screenshots, variable defs, component metadata
                       → AI generates code matching both code AND design
```

### 7.2 Setup для Cursor

1. Install Figma desktop app (currently required для MCP, planned to remove)
2. В Cursor: Settings → Features → MCP Servers
3. Add server:
   ```json
   {
     "name": "figma",
     "command": "npx",
     "args": ["-y", "@figma/mcp-server"]
   }
   ```
4. Restart Cursor
5. В Figma: Plugins → Run «Cursor + Code Connect» plugin
6. Confirm connection

### 7.3 Setup для Claude Code

```bash
# В project root
cat > .mcp.json << 'EOF'
{
  "mcpServers": {
    "figma": {
      "command": "npx",
      "args": ["-y", "@figma/mcp-server"],
      "env": {
        "FIGMA_ACCESS_TOKEN": "${FIGMA_ACCESS_TOKEN}"
      }
    }
  }
}
EOF

# Restart Claude Code session
```

Verify: `/mcp` команда в Claude Code должна показать figma server status.

### 7.4 Workflow с MCP активным

```
1. Designer обновляет Button component в Figma
2. Code Connect mapping остаётся valid (variant names не изменились)
3. Engineer открывает Cursor / Claude Code
4. Asks AI: "Implement the Sign Up form section that designer made"
5. AI:
   - Queries MCP for Figma screenshot и component refs
   - Reads .figma.ts files for code mappings
   - Generates React using correct shadcn/ui Button с correct variants
   - Output matches design pixel-close
```

---

## 8. Figma → code 2024→2026 evolution

### 8.1 Timeline

| Date | Event |
|------|-------|
| 2024-Q1 | Code Connect launch (beta) — `figma.connect()` API |
| 2024-Q2 | TypeScript types, more frameworks (Swift, Compose, HTML) |
| 2024-Q4 | Code Connect 1.0 GA |
| 2025-Q1 | Figma MCP server announced (beta) |
| 2025-Q2 | shadcn/ui ecosystem adopts Code Connect (shadcncraft, shadcndesign) |
| 2025-Q4 | Code Connect 1.4 — improved Storybook integration |
| 2026-Q1 | shadcn/ui Tailwind v4 update (December 2025) — new variable system |
| 2026-Q2 (apr) | Code Connect 1.4.4 — `--force` flag, Lodash CVE fix |
| Roadmap | MCP without desktop app, deeper codebase integration, simpler setup wizard |

### 8.2 Что изменилось concept-wise

**2024:** Code Connect = «manually map Figma → code, AI hopes use it»
**2025:** Code Connect + MCP = «AI agents actively query both»
**2026:** Code Connect + MCP + Agent Skills = «end-to-end design → code automation»

### 8.3 Upcoming (по roadmap)

- **Standalone MCP** — без Figma desktop app dependency
- **Auto-discovery** — Code Connect инfers mappings from JSDoc/component naming conventions
- **Bi-directional sync** — code changes propose Figma component updates
- **More frameworks** — Vue, Svelte, Solid

---

## 9. Example workflow PR

### 9.1 Сценарий

Designer добавил новый Alert component в Figma DS. Engineer должен:
1. Implement React component
2. Add Code Connect mapping
3. Publish

### 9.2 Step-by-step

**Branch + scaffold:**
```bash
git checkout -b feat/alert-component

# Use shadcn pattern
npx shadcn@latest add alert
# Creates components/ui/alert.tsx
```

**Implement component (`components/ui/alert.tsx`):**
```typescript
import { cva, type VariantProps } from 'class-variance-authority'

const alertVariants = cva('rounded-lg border p-4 flex gap-3', {
  variants: {
    variant: {
      default: 'bg-background text-foreground',
      info: 'bg-blue-50 text-blue-900 border-blue-200',
      success: 'bg-green-50 text-green-900 border-green-200',
      warning: 'bg-yellow-50 text-yellow-900 border-yellow-200',
      destructive: 'bg-red-50 text-red-900 border-red-200',
    },
  },
  defaultVariants: { variant: 'default' },
})

interface AlertProps extends VariantProps<typeof alertVariants> {
  title: string
  description?: string
  icon?: React.ReactNode
}

export function Alert({ variant, title, description, icon }: AlertProps) {
  return (
    <div className={alertVariants({ variant })} role="alert">
      {icon}
      <div>
        <p className="font-semibold">{title}</p>
        {description && <p className="text-sm mt-1">{description}</p>}
      </div>
    </div>
  )
}
```

**Add Code Connect (`components/ui/alert.figma.ts`):**
```typescript
import figma from '@figma/code-connect'
import { Alert } from './alert'

figma.connect(Alert, 'https://www.figma.com/file/FILE_KEY/?node-id=10:20', {
  props: {
    title: figma.string('Title'),
    description: figma.string('Description'),
    showDescription: figma.boolean('Has Description'),
    variant: figma.enum('Variant', {
      Default: 'default',
      Info: 'info',
      Success: 'success',
      Warning: 'warning',
      Error: 'destructive',
    }),
    icon: figma.boolean('Has Icon', {
      true: figma.instance('Icon'),
      false: undefined,
    }),
  },
  example: ({ title, description, showDescription, variant, icon }) => (
    <Alert
      variant={variant}
      title={title}
      description={showDescription ? description : undefined}
      icon={icon}
    />
  ),
})
```

**Validate:**
```bash
# Local parse
npx figma connect parse

# Should output:
# ✓ components/ui/alert.figma.ts — valid
```

**Test (Storybook):**
```typescript
// components/ui/alert.stories.tsx
import type { Meta, StoryObj } from '@storybook/react'
import { Alert } from './alert'

const meta: Meta<typeof Alert> = {
  component: Alert,
  argTypes: {
    variant: {
      control: 'select',
      options: ['default', 'info', 'success', 'warning', 'destructive'],
    },
  },
}

export default meta

export const Info: StoryObj<typeof Alert> = {
  args: {
    variant: 'info',
    title: 'Heads up!',
    description: 'You can add components to your app using the cli.',
  },
}
```

**Commit + push:**
```bash
git add components/ui/alert.tsx components/ui/alert.figma.ts components/ui/alert.stories.tsx
git commit -m "feat: add Alert component with Code Connect mapping"
git push origin feat/alert-component
```

**CI publishes (на merge to main):**
```yaml
# .github/workflows/code-connect.yml
name: Code Connect Publish
on:
  push:
    branches: [main]
    paths:
      - 'components/**/*.figma.ts'
jobs:
  publish:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: 20
      - run: npm ci
      - run: npx figma connect publish
        env:
          FIGMA_ACCESS_TOKEN: ${{ secrets.FIGMA_ACCESS_TOKEN }}
```

**Verify:**
1. Open Figma file
2. Switch to Dev Mode
3. Select Alert component → should show your `<Alert />` snippet с correct variant
4. Open Cursor/Claude Code → ask «Add a warning alert to the dashboard» → should generate using your Alert component

---

## 10. Что значит «proper Code Connect coverage» для middle/senior portfolio

| Aspect | Expected level |
|--------|----------------|
| Coverage % | 80%+ of frequently-used components |
| Per-component file | `Component.figma.ts` alongside `component.tsx` |
| Variants mapped | All variants represented in Figma have explicit mapping |
| MCP server configured | At least one AI client (Cursor / Claude Code) с figma MCP active |
| CI publishing | Auto-publish on merge, не manual `figma connect publish` |
| Documentation | README.md в repo explaining workflow для new contributors |
| Storybook integration | Stories also reference same component, code samples consistent |

---

## Further reading

- [developers.figma.com/docs/code-connect/quickstart-guide/](https://developers.figma.com/docs/code-connect/quickstart-guide/) — official quickstart (CLI)
- [developers.figma.com/docs/code-connect/template-files/](https://developers.figma.com/docs/code-connect/template-files/) — template files reference
- [developers.figma.com/docs/code-connect/html/](https://developers.figma.com/docs/code-connect/html/) — Web Components / HTML setup
- [developers.figma.com/docs/figma-mcp-server/](https://developers.figma.com/docs/figma-mcp-server/) — MCP server docs
- [figma.com/blog/introducing-figma-mcp-server/](https://www.figma.com/blog/introducing-figma-mcp-server/) — MCP server announcement (2025)
- [help.figma.com/hc/en-us/articles/23920389749655-Code-Connect](https://help.figma.com/hc/en-us/articles/23920389749655-Code-Connect) — Figma Help Center
- [npmjs.com/package/@figma/code-connect](https://www.npmjs.com/package/@figma/code-connect) — npm package, version history
- [github.com/figma/code-connect/releases](https://github.com/figma/code-connect/releases) — release notes
- [shadcncraft.com/blog/how-to-use-figma-code-connect-with-the-shadcraft-shadcn-ui-kit](https://shadcncraft.com/blog/how-to-use-figma-code-connect-with-the-shadcraft-shadcn-ui-kit) — shadcn-specific kit setup
- [shadcndesign.com/blog/the-shadcn-ui-kit-for-figma-update-may-2025](https://www.shadcndesign.com/blog/the-shadcn-ui-kit-for-figma-update-may-2025) — May 2025 update
- [www.francescatabor.com/articles/2026/3/31/figma-code-connect](https://www.francescatabor.com/articles/2026/3/31/figma-code-connect) — practical write-up Mar 2026
- [www.designsystemscollective.com/how-we-reduced-design-development-friction-for-the-design-system-using-figma-2194ffbadb52](https://www.designsystemscollective.com/how-we-reduced-design-development-friction-for-the-design-system-using-figma-2194ffbadb52) — case study
- Книга: «Design Tokens in Compose Apps» (доступна в Manning) — для Android параллели

## Cross-references
- `./spotify_encore_mcp_first_ds.md` — sibling: Spotify Encore + MCP server pioneering
- `./design_tokens.md` — token format DTCG, OKLCH, multi-mode
- `./component_architecture.md` — variants, slots, composition patterns
- `./atlassian_design_system.md` — sibling case: Code Connect adoption в large org
- `../11_practice_workflow/linear_design_culture.md` — Linear's «design is reference» (alt-approach к Code Connect)
- `../11_practice_workflow/stripe_design_engineering.md` — Stripe design engineering context
- `../11_practice_workflow/production_workflow_deep_dive_2026.md` — Code Connect в landscape
- `../01_foundation/ux_ui_tools_landscape_2026.md` — tools layer

## Changelog
- 2026-05-03 — создан. Snapshot Code Connect к маю 2026: 1.4.4 release, MCP server beta, shadcn/ui + Radix + Tailwind практический setup, 5 главных pitfalls, full PR example workflow для Alert component.
