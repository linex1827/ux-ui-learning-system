# 03 — Component Architecture: composition, slots, compound components

## TL;DR

Хороший компонент — composable, предсказуемый, с минимальным API. Три парадигмы API: **props** (flat config), **variants** (enumerated), **slots** (composition). Правило: composition over configuration — не добавляй 15-й prop, дай slot. Compound components (`Menu.Root + Menu.Trigger + Menu.Item`) выносят структуру наружу, давая контроль без рассыпания API. Controlled vs uncontrolled — кто владеет state. Polymorphic `as` prop (Radix) — один компонент рендерится как разные элементы. Figma Component Properties (Boolean / Text / Instance Swap / Variant) — mirror кодового API в canvas. Современная реализация: Radix UI, Ark UI (headless) + shadcn/ui (copy-paste styled). Figma Slots 2024 — native композиция в canvas.

---

## 1. Зачем архитектура компонента — теория

Компонент без архитектуры = класс с 40 bool-параметрами и регулярным expanding API. Через год никто не помнит, какие комбинации допустимы. Правильная архитектура решает:

1. **Предсказуемость.** Один компонент — один ментальный образ.
2. **Расширяемость.** Новая фича не требует нового prop.
3. **Composability.** Можно собирать сложные из простых.
4. **Accessibility на уровне API.** Контракт принуждает разработчика сделать правильно.

Backend-аналогия: component API ≈ REST/RPC endpoint. Плохой API = 40-параметровая GET с опциональными флагами; хороший = resource hierarchy + verbs. Для компонентов это **composition** вместо **configuration**.

---

## 2. Три парадигмы API

### 2.1 Props (flat configuration)

Все опции — поля объекта на верхнем уровне.

```tsx
<Button
  variant="primary"
  size="md"
  disabled={false}
  loading={false}
  icon={<PlusIcon />}
  iconPosition="leading"
  fullWidth={false}
  destructive={false}
  onClick={handleClick}
>
  Save
</Button>
```

**Плюсы:** компактный, декларативный, понятный IDE.
**Минусы:** при росте API prop'ы множатся (15+ — знак проблемы), комбинации неочевидны, нельзя вложить произвольный контент в нестандартное место.

**Когда работает:** atoms (Button, Badge, Input), где контент простой и количество осей вариации конечно.

### 2.2 Variants (enumerated states)

Props сводятся к enum-значениям. Variants — subset props, описывающий комбинированные состояния.

```tsx
<Alert variant="warning" size="sm">
  Session expires in 5 minutes
</Alert>
```

Variants обычно реализуются через **variant library**: class-variance-authority (cva), stitches, vanilla-extract.

```tsx
const button = cva('button-base', {
  variants: {
    variant: {
      primary: 'bg-blue-600 text-white',
      secondary: 'bg-slate-100 text-slate-900',
      ghost: 'bg-transparent text-slate-700',
    },
    size: {
      sm: 'px-3 py-1.5 text-sm',
      md: 'px-4 py-2 text-base',
      lg: 'px-6 py-3 text-lg',
    },
    destructive: {
      true: 'bg-red-600 text-white hover:bg-red-700',
    },
  },
  compoundVariants: [
    { variant: 'primary', destructive: true, class: 'bg-red-600' },
  ],
  defaultVariants: { variant: 'primary', size: 'md' },
});
```

**Плюсы:** маленький набор осей, предсказуемо, tooling генерирует types.
**Минусы:** комбинаторный взрыв — `3 variants × 3 sizes × 2 destructive = 18 states`. Тестирование растёт.

**Когда работает:** atoms с небольшим числом оcей (2–4).

### 2.3 Slots (composition)

Компонент принимает child-элементы в именованные «дырки».

```tsx
<Card>
  <Card.Header>
    <Card.Title>Weekly report</Card.Title>
    <Card.Actions>
      <Button variant="ghost" size="sm">Share</Button>
    </Card.Actions>
  </Card.Header>
  <Card.Body>
    <Chart data={...} />
  </Card.Body>
  <Card.Footer>
    <Button variant="primary">Download</Button>
  </Card.Footer>
</Card>
```

**Плюсы:** произвольный контент в любом месте, нет prop-explosion, легко расширять.
**Минусы:** больше boilerplate, требует disciplined API, DX сложнее.

**Когда работает:** molecules, organisms — любой компонент со структурой.

### 2.4 Матрица выбора парадигмы

| Сценарий | Парадигма |
|----------|-----------|
| Текст + иконка + 3 state | Props |
| 3 variants × 3 sizes | Variants |
| Card с произвольным содержимым | Slots |
| Button с опциональной иконкой слева/справа | Slots (leadingIcon/trailingIcon) |
| Modal с header/body/footer | Slots (compound) |
| Dropdown menu | Compound (Menu.Root + Menu.Item) |
| DataTable с custom cells | Slots (render prop или compound) |

**Rule of thumb:** начинай с props → при росте (7+) вводи variants → при структурной composition переходи к slots.

---

## 3. Button как canonical API пример

### 3.1 Эволюция API

**V1 — naïve:**
```tsx
<Button>Save</Button>
```

**V2 — добавилась вариация:**
```tsx
<Button variant="primary">Save</Button>
<Button variant="secondary">Cancel</Button>
```

**V3 — добавились sizes:**
```tsx
<Button variant="primary" size="md">Save</Button>
```

**V4 — иконки:**
```tsx
<Button variant="primary" leadingIcon={<PlusIcon />}>New</Button>
<Button variant="secondary" trailingIcon={<ArrowIcon />}>Next</Button>
```

**V5 — states:**
```tsx
<Button variant="primary" loading>Saving…</Button>
<Button variant="primary" disabled>Save</Button>
```

**V6 — destructive (модификатор):**
```tsx
<Button variant="primary" destructive>Delete</Button>
```

**V7 — polymorphic (link or button):**
```tsx
<Button as="a" href="/next">Next</Button>
```

### 3.2 Итоговый API

```tsx
type ButtonProps = {
  // основная вариация
  variant?: 'primary' | 'secondary' | 'ghost';
  size?: 'sm' | 'md' | 'lg';

  // модификаторы (booleans, модифицирующие variant)
  destructive?: boolean;
  fullWidth?: boolean;

  // slots
  leadingIcon?: React.ReactNode;
  trailingIcon?: React.ReactNode;
  children?: React.ReactNode;

  // state
  loading?: boolean;
  disabled?: boolean;

  // polymorphic
  as?: React.ElementType;

  // HTMLButtonElement props (type, onClick, form, ...)
} & React.ButtonHTMLAttributes<HTMLButtonElement>;
```

### 3.3 Почему не добавить больше props

Контрпример — плохой API:

```tsx
<Button
  type="primary"
  startDecorator={<Icon />}
  endDecorator={<Icon />}
  menuItems={[...]}
  dropdownPosition="bottom-left"
  tooltipText="..."
  confirmDialog={{...}}
/>
```

Это уже не Button — это ButtonWithMenuAndTooltipAndConfirmation. Decompose:

```tsx
<DropdownMenu>
  <DropdownMenu.Trigger>
    <Tooltip content="...">
      <Button>Actions</Button>
    </Tooltip>
  </DropdownMenu.Trigger>
  <DropdownMenu.Content>
    <DropdownMenu.Item>...</DropdownMenu.Item>
  </DropdownMenu.Content>
</DropdownMenu>
```

Каждый компонент делает одно дело. Composition собирает сложное.

---

## 4. Compound components pattern

### 4.1 Определение

Несколько компонентов, которые работают как единое целое, разделяя state через Context:

```tsx
<Tabs defaultValue="account">
  <Tabs.List>
    <Tabs.Tab value="account">Account</Tabs.Tab>
    <Tabs.Tab value="billing">Billing</Tabs.Tab>
  </Tabs.List>
  <Tabs.Panel value="account">
    <AccountSettings />
  </Tabs.Panel>
  <Tabs.Panel value="billing">
    <BillingSettings />
  </Tabs.Panel>
</Tabs>
```

### 4.2 Внутри

```tsx
const TabsContext = createContext<{
  value: string;
  setValue: (v: string) => void;
} | null>(null);

function Tabs({ defaultValue, children }) {
  const [value, setValue] = useState(defaultValue);
  return (
    <TabsContext.Provider value={{ value, setValue }}>
      {children}
    </TabsContext.Provider>
  );
}

function TabsTab({ value, children }) {
  const ctx = useContext(TabsContext);
  const isActive = ctx.value === value;
  return (
    <button
      role="tab"
      aria-selected={isActive}
      onClick={() => ctx.setValue(value)}
    >
      {children}
    </button>
  );
}

Tabs.List = TabsList;
Tabs.Tab = TabsTab;
Tabs.Panel = TabsPanel;
```

### 4.3 Почему compound лучше flat

Flat API:
```tsx
<Tabs
  tabs={[
    { value: 'account', label: 'Account', content: <Account /> },
    { value: 'billing', label: 'Billing', content: <Billing /> },
  ]}
/>
```

Проблемы:
- Нельзя кастомизировать отдельный tab (добавить badge, иконку).
- Layout (horizontal/vertical) — новый prop.
- Panel внутри Tab? — ещё prop.
- A11y-атрибуты внутри, не контролируешь.

Compound:
- Структура наружу → можно вставить что угодно.
- Layout определяется расположением в DOM.
- A11y делает компонент (role=tab, aria-selected).

### 4.4 Паттерн доступен в

- **Radix UI** — дефолтная форма компонентов.
- **Ark UI** — framework-agnostic (React, Vue, Solid).
- **React Aria Components** — Adobe, accessibility-first.
- **Headless UI** — Tailwind Labs.

---

## 5. Controlled vs uncontrolled

### 5.1 Определения

**Uncontrolled** — state живёт внутри компонента, родитель не знает.

```tsx
<Input defaultValue="initial" />
```

**Controlled** — state живёт у родителя, передаётся через props.

```tsx
<Input value={value} onChange={setValue} />
```

### 5.2 Правило API

Хороший компонент поддерживает **оба режима**. Пример:

```tsx
type InputProps = {
  value?: string;           // controlled
  defaultValue?: string;    // uncontrolled
  onChange?: (v: string) => void;
};

function Input({ value, defaultValue, onChange }) {
  const [internal, setInternal] = useState(defaultValue ?? '');
  const isControlled = value !== undefined;
  const current = isControlled ? value : internal;

  const handleChange = (v: string) => {
    if (!isControlled) setInternal(v);
    onChange?.(v);
  };

  return <input value={current} onChange={e => handleChange(e.target.value)} />;
}
```

Поддерживать обе формы — convention React.

### 5.3 Когда какой

| Case | Controlled | Uncontrolled |
|------|-----------|--------------|
| Форма с валидацией | ✓ | — |
| Tabs (активная tab) | — (обычно) | ✓ |
| Modal open/close | ✓ | ✓ (обе) |
| Dropdown open state | ✓ | ✓ |
| Input в search | ✓ (debounced) | — |
| Input в form с react-hook-form | ✓ | — |

### 5.4 Красный флаг

- Только controlled → каждый consumer управляет state даже для trivial кейсов.
- Только uncontrolled → нельзя synchronize с бизнес-логикой (нельзя программно очистить).

---

## 6. Named slots

### 6.1 Через React children-массив

Самый наивный способ — просто children:

```tsx
<Card>
  <h2>Title</h2>
  <p>Body</p>
  <Button>Action</Button>
</Card>
```

Проблема: не отличить, что где. Стили применятся как попало.

### 6.2 Через компонентные slots (compound)

Уже рассмотрено:

```tsx
<Card>
  <Card.Header>Title</Card.Header>
  <Card.Body>Body</Card.Body>
  <Card.Footer><Button>Action</Button></Card.Footer>
</Card>
```

### 6.3 Через prop-slots

Для простых случаев — slot как prop:

```tsx
<Button
  leadingIcon={<PlusIcon />}
  trailingIcon={<ArrowIcon />}
>
  Add
</Button>

<PageHeader
  title="Users"
  description="Manage your team"
  actions={<Button>Invite</Button>}
  breadcrumb={<Breadcrumb items={...} />}
/>
```

**Правило выбора:** если slot имеет собственную структуру или child-компоненты — compound. Если один ReactNode — prop.

### 6.4 Figma Slots (2024)

Figma представила Slots в 2024 — native composition-механизм в canvas:

```
Card component
├── Slot: Header  (accepts Text, Badge, Icon)
├── Slot: Body    (any frame)
└── Slot: Footer  (any frame)
```

Дизайнер вставляет Card, заполняет slots произвольными instances. Mirror code API в canvas.

См. [`../07_tools_stack/02_figma_mastery.md`](../07_tools_stack/02_figma_mastery.md).

---

## 7. Polymorphic component (as prop)

### 7.1 Проблема

Кнопка должна быть `<button>`, когда это действие, и `<a>`, когда это ссылка. Семантически разные элементы. Два компонента — дублирование.

### 7.2 Решение: `as` prop

```tsx
<Button as="a" href="/next">Next page</Button>
<Button as="button" onClick={submit}>Submit</Button>
<Button as={Link} to="/next">Next (react-router)</Button>
```

### 7.3 Реализация

```tsx
type ButtonProps<T extends React.ElementType> = {
  as?: T;
  variant?: 'primary' | 'secondary';
  children: React.ReactNode;
} & Omit<React.ComponentPropsWithoutRef<T>, 'as' | 'children'>;

function Button<T extends React.ElementType = 'button'>({
  as,
  variant = 'primary',
  children,
  ...rest
}: ButtonProps<T>) {
  const Component = as || 'button';
  return (
    <Component className={buttonClass(variant)} {...rest}>
      {children}
    </Component>
  );
}
```

### 7.4 Radix `asChild` pattern

Radix использует другой подход — `asChild` prop, который передаёт props child-компоненту:

```tsx
<Button asChild>
  <Link href="/next">Next page</Link>
</Button>
```

Внутри Button клонирует child через `React.cloneElement` или Radix Slot. Удобнее, когда child уже рендерит элемент с нужной семантикой.

### 7.5 Когда применять

- **Button/Link dual nature** — самый частый кейс.
- **Text/Heading уровней** — `<Heading level={2}>` → `<h2>`.
- **Container-primitives** — `<Box as="section">`.

---

## 8. Figma Component Properties

Figma с 2022 поддерживает 4 типа properties, которые mirror-ят код-API.

### 8.1 Variant

Enumerated значения — аналог variant prop:

```
Button component
├── Property: variant (Variant) → primary | secondary | ghost
├── Property: size (Variant) → sm | md | lg
└── Property: state (Variant) → default | hover | active | disabled
```

Комбинаторика: 3 × 3 × 4 = 36 состояний в variants matrix.

### 8.2 Boolean

Вкл/выкл отдельных элементов:

```
Button component
├── Property: showLeadingIcon (Boolean)
├── Property: showTrailingIcon (Boolean)
└── Property: loading (Boolean)
```

Boolean управляет visibility layer-ов внутри компонента.

### 8.3 Text

Строка для текстового content:

```
Button component
└── Property: label (Text) → default "Button"
```

В коде соответствует children.

### 8.4 Instance Swap

Слот для nested instance — аналог prop-slots:

```
Button component
├── Property: leadingIcon (Instance Swap) → default Icon/Arrow
└── Property: trailingIcon (Instance Swap) → default null
```

В коде — ReactNode slot.

### 8.5 Mapping код ↔ Figma

| Code | Figma Property |
|------|---------------|
| `variant="primary"` | Variant property |
| `size="md"` | Variant property |
| `disabled={true}` | Boolean property |
| `children="Save"` | Text property |
| `leadingIcon={<Icon/>}` | Instance Swap |
| `as="a"` | (не маппится directly, через Code Connect) |

Figma Code Connect (2024) — официальный механизм маппинга. Видит Figma component → генерирует соответствующий JSX с нужными props. См. [`../07_tools_stack/05_handoff_devmode_storybook.md`](../07_tools_stack/05_handoff_devmode_storybook.md).

### 8.6 Slots (2024) vs Instance Swap

Slots — полноценные «дырки» в layout, принимающие любой контент. Instance Swap — conditional swap одного конкретного instance. Slots гибче, Instance Swap проще.

**Rule of thumb:** для icon — Instance Swap; для header/body/footer — Slot.

---

## 9. Реализации (2026 state of the art)

### 9.1 Radix UI (WorkOS)

**Headless** primitives с accessibility out of the box.

- `@radix-ui/react-dialog`, `-dropdown-menu`, `-tabs`, `-accordion`, `-select`, `-toast` и др.
- Compound-паттерн: `Dialog.Root + Dialog.Trigger + Dialog.Content`.
- Без стилей — ты стилизуешь сам.
- `asChild` prop — polymorphic.

```tsx
import * as Dialog from '@radix-ui/react-dialog';

<Dialog.Root>
  <Dialog.Trigger asChild>
    <Button>Open</Button>
  </Dialog.Trigger>
  <Dialog.Portal>
    <Dialog.Overlay />
    <Dialog.Content>
      <Dialog.Title>Title</Dialog.Title>
      <Dialog.Description>Desc</Dialog.Description>
      <Dialog.Close>Close</Dialog.Close>
    </Dialog.Content>
  </Dialog.Portal>
</Dialog.Root>
```

### 9.2 shadcn/ui

Не npm-библиотека, а **реестр копируемых компонентов**. Берёшь CLI:

```bash
npx shadcn@latest add button dialog dropdown-menu
```

Компоненты попадают в `components/ui/` — код твой, можешь модифицировать. Под капотом Radix + Tailwind + cva.

Почему взлетело: владеешь кодом, нет vendor lock-in, Tailwind-convention.

### 9.3 Ark UI (Chakra team)

Framework-agnostic (React, Vue, Solid). State Machines на XState. Headless + compound, альтернатива Radix для multi-framework команд.

### 9.4 React Aria Components (Adobe)

Adobe Spectrum + React Aria. Гиперфокус на accessibility и internationalization (i18n, RTL, screen readers). Compound pattern, polymorphic `as` через Slot.

### 9.5 Headless UI (Tailwind Labs)

Меньший набор (Dialog, Menu, Tabs, ...), React + Vue. Comes with Tailwind examples.

### 9.6 Сравнение

| Library | Framework | Стили | Compound | Polymorphic | Accessibility |
|---------|----------|-------|----------|-------------|---------------|
| Radix UI | React | нет (headless) | ✓ | `asChild` | ✓ |
| shadcn/ui | React | Tailwind (copy-paste) | ✓ | `asChild` | ✓ |
| Ark UI | multi | нет | ✓ | — | ✓ |
| React Aria Components | React | нет | ✓ | ✓ | ★ (best) |
| Headless UI | React, Vue | нет | ✓ | — | ✓ |

### 9.7 Когда что

- **Tailwind-based product** — shadcn/ui (быстрее всего).
- **Custom styling system** — Radix как primitives.
- **Multi-framework (React + Vue)** — Ark UI.
- **Enterprise a11y priority** — React Aria Components.
- **Квик прототип** — Headless UI.

---

## 10. Figma ↔ код: полный цикл

### 10.1 Контракт

Figma компонент и код-компонент должны иметь **одинаковые API** (по возможности):

| Figma | Code | API |
|-------|------|-----|
| Component: Button | Component: Button | one-to-one |
| Variant: variant = primary/secondary/ghost | prop: variant | |
| Variant: size = sm/md/lg | prop: size | |
| Boolean: showIcon | prop: leadingIcon (nullable) | |
| Instance Swap: icon | prop: leadingIcon (ReactNode) | |
| Text: label | children | |

### 10.2 Code Connect (Figma, 2024)

Официальная механика линка Figma компонент ↔ React-компонент:

```tsx
// Button.figma.tsx
import { figma } from '@figma/code-connect';
import { Button } from './Button';

figma.connect(Button, 'https://figma.com/...node-id=1:2', {
  props: {
    variant: figma.enum('variant', {
      primary: 'primary',
      secondary: 'secondary',
      ghost: 'ghost',
    }),
    size: figma.enum('size', { sm: 'sm', md: 'md', lg: 'lg' }),
    leadingIcon: figma.instance('leadingIcon'),
    label: figma.textContent('label'),
    disabled: figma.boolean('disabled'),
  },
  example: ({ variant, size, leadingIcon, label, disabled }) =>
    <Button variant={variant} size={size} leadingIcon={leadingIcon} disabled={disabled}>
      {label}
    </Button>,
});
```

В Figma Dev Mode разработчик видит настоящий JSX вместо автогенерённого CSS.

### 10.3 Storybook stories

```tsx
// Button.stories.tsx
export default {
  title: 'Atoms/Button',
  component: Button,
  argTypes: {
    variant: { control: 'select', options: ['primary', 'secondary', 'ghost'] },
    size: { control: 'select', options: ['sm', 'md', 'lg'] },
    disabled: { control: 'boolean' },
  },
};

export const Primary = { args: { variant: 'primary', children: 'Save' } };
export const WithIcon = {
  args: { variant: 'primary', leadingIcon: <PlusIcon />, children: 'Add' }
};
export const Loading = { args: { loading: true, children: 'Saving…' } };
```

Storybook mirrors Figma variants.

---

## 11. Red flags / частые ошибки

1. **15+ props в одном компоненте.** Знак: нужен slot / разделить на под-компоненты.
2. **Props взаимоисключают.** `variant="primary" destructive` — валидно? Описать через compound variants.
3. **Нет controlled mode.** Только `defaultValue` → синхронизация с business-state невозможна.
4. **Нет uncontrolled mode.** Простейший modal требует `const [open, setOpen]` — boilerplate.
5. **Component владеет всей структурой.** `<DataTable columns={...} rows={...} />` без кастомизации ячеек.
6. **Без `as` / polymorphic.** `<Button>` нельзя превратить в `<a>` — придётся делать второй компонент.
7. **Figma компонент не совпадает с кодом.** Variant в Figma — primary/secondary/tertiary, в коде — primary/secondary/ghost. Наглядный знак отсутствия sync.
8. **Нет default values.** Каждое использование — всё прописывать.
9. **A11y в consumer'е.** Compound не берёт на себя `aria-*`, разработчик сам.
10. **Named slots через positional children.** `<Card>{title}{body}{footer}</Card>` — порядок не гарантирован.
11. **Prop "className" протекает без контроля.** Consumer ломает стили — нужен `cn()` merging + контракт.
12. **Нет Code Connect для Figma.** Dev Mode показывает авто-CSS — не совпадает с DS-компонентом.
13. **Compound без Context — state в каждом child.** Parent не знает, какой tab активен.
14. **Tailwind + без cva.** Стиль-классы как строка — нет type safety, компаундер не работает.
15. **Только forwardRef забыт.** Ref не передаётся — библиотеки типа react-hook-form не могут к fokus.

---

## 12. Practical workflow: новый компонент

1. **Анализ use cases.** 3–5 реальных сценариев. Без use cases — не делать.
2. **API first.** Написать TSX-вызов до реализации. Это force-мыслить про DX.
3. **Decompose, if needed.** Выделить compound-части (Trigger, Content, Item).
4. **Primitives или own.** Radix/Ark как основа → свои стили. Или с нуля, если specific.
5. **Controlled + uncontrolled.** Оба режима, контракт `value/defaultValue`.
6. **Variants через cva.** Список осей + defaults + compound variants.
7. **Slots для composition.** Named slots (leading/trailing), compound-API для структуры.
8. **Polymorphic, если нужно.** `as` prop или `asChild`.
9. **Ref forwarding.** `React.forwardRef` — автоматически в shadcn.
10. **A11y built-in.** ARIA, keyboard, focus management — внутри компонента.
11. **Storybook stories.** Все variants, edge cases (loading, disabled, long text).
12. **Figma mirror.** Variants = Figma Variant properties, booleans = Figma Boolean, slots = Instance Swap / Slots.
13. **Code Connect.** Связать Figma ↔ код.
14. **Документация.** Usage, props, examples. См. [`04_documentation_governance.md`](04_documentation_governance.md).

Время на senior-качественный Button+Dialog+Dropdown: 3–5 дней senior-дизайнера + frontend-парная работа.

---

## 13. Cheat sheet: архитектурные решения

| Задача | Решение |
|--------|---------|
| Несколько вариантов одного компонента | variants (cva) |
| Произвольный контент внутри | slots (named) |
| Сложная структура (header/body/footer) | compound components |
| State живёт снаружи | controlled |
| Simple usage | uncontrolled с defaultValue |
| Button как link | `as` prop / `asChild` |
| Прокинуть ref | forwardRef |
| A11y | headless lib (Radix) как база |
| Кастомизация styles | cn() + className prop |
| Figma sync | Component Properties + Code Connect |
| Storybook vs Figma | те же variants, те же slots |

---

## 14. Further reading

- [Radix UI documentation](https://www.radix-ui.com/primitives) — headless primitives reference.
- [shadcn/ui](https://ui.shadcn.com) — copy-paste components based on Radix.
- [Ark UI](https://ark-ui.com) — framework-agnostic headless.
- [React Aria Components (Adobe)](https://react-spectrum.adobe.com/react-aria/) — a11y-first.
- [Compound Components (Kent C. Dodds)](https://kentcdodds.com/blog/compound-components-with-react-hooks) — классическая статья про pattern.
- [Controlled vs Uncontrolled (React docs)](https://react.dev/reference/react-dom/components/input#controlling-an-input-with-a-state-variable) — официальный референс.
- [Polymorphic components in TypeScript (Ohans Emmanuel)](https://www.freecodecamp.org/news/build-strongly-typed-polymorphic-components-with-react-and-typescript/) — типизация `as`.
- [Figma Code Connect docs](https://www.figma.com/code-connect-docs/) — mapping Figma ↔ React/Vue/SwiftUI.
- [Figma Slots announcement](https://www.figma.com/blog/introducing-slots/) — Figma blog 2024.
- [class-variance-authority (cva)](https://cva.style) — variants-библиотека.

---

## Cross-references

- [`01_atomic_design.md`](01_atomic_design.md) — atoms/molecules/organisms уровни для compound-components.
- [`02_design_tokens.md`](02_design_tokens.md) — tokens, которые потребляет вариант/slot.
- [`04_documentation_governance.md`](04_documentation_governance.md) — как документировать компонент API.
- [`05_theming_versioning.md`](05_theming_versioning.md) — breaking changes в API.
- [`../06_accessibility/01_wcag_principles.md`](../06_accessibility/01_wcag_principles.md) — a11y внутри компонентов.
- [`../07_tools_stack/02_figma_mastery.md`](../07_tools_stack/02_figma_mastery.md) — Figma Component Properties + Slots.
- [`../07_tools_stack/05_handoff_devmode_storybook.md`](../07_tools_stack/05_handoff_devmode_storybook.md) — Code Connect, Storybook.

---

## Changelog

- **2026-04-20** — создан как часть roadmap. Покрывает props/variants/slots, compound components, controlled/uncontrolled, polymorphic, Figma Component Properties, Radix/shadcn/Ark/React Aria.
