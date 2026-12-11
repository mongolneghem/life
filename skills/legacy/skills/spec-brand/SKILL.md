---
name: spec-brand
description: SDD spec phase 2 — UI branding (өнгө, фонт, зай, tone), design tokens, Figma. "spec-brand", "s-brand" гэж бичихэд ашиглана.
---
# spec-brand (alias: `s-brand`)

**Зорилго:** Бүтээгдэхүүний харагдах байдлын дүрэм — FE кодонд шууд орох **design tokens**.

## Оролт
- `docs/spec/goal.md` (хэрэглэгч, tone)
- Байгаа лого, brand guide, Figma link (байвал)

## Talk — асуултууд
1. Ямар мэдрэмж төрүүлэх вэ? (итгэлтэй/санхүү, хөгжилтэй, минимал …) 3 үгээр.
2. Үндсэн өнгө, лого байгаа юу?
3. Dark mode хэрэгтэй юу?
4. Платформ: web, mobile web, native? Хамгийн бага дэлгэц?
5. Кирилл фонт дэмжих ёстой (монгол) — ямар фонт?
6. Ашиглах UI kit: shadcn/ui, MUI, Ant, өөрийн?
7. Хүртээмж (contrast AA) шаардлагатай юу?

## Гаралт
- `docs/spec/brand.md` — tone, өнгө, фонт, зай, radius, shadow, icon, жишээ
- `docs/spec/tokens.json` — FE theme-д шууд орно:
```json
{ "color": { "primary": "#...", "bg": "#...", "text": "#...", "danger": "#..." },
  "font": { "sans": "Inter, sans-serif", "size": { "sm": 14, "md": 16, "lg": 20 } },
  "space": [0, 4, 8, 12, 16, 24, 32], "radius": { "sm": 4, "md": 8 } }
```

## Do (`do it`)
- Figma MCP холбогдсон бол → Figma дээр style guide хуудас (өнгө, typography, button, input) үүсгэнэ.
- Холбогдоогүй бол → `brand.md` + `tokens.json` л бичнэ.

## DoD (gate)
- [ ] tokens.json-д бүх өнгө semantic нэртэй (primary, danger …, `blue-500` биш)
- [ ] Текст/дэвсгэрийн contrast шалгасан
- [ ] Кирилл фонт сонгогдсон

## Дараа
`next` → `spec-ux`. `back spec-brand` → `impl-fe-base` theme stale.
