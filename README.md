# 🚀 FiveM + Vue + Tailwind + shadcn/ui Boilerplate
A sleek, production ready boilerplate for building modern FiveM NUI interfaces using Vue, Tailwind v4, and shadcn.
Designed for speed, scalability, and easy development.

## ✨ Features
- 🔌 FiveM NUI-ready - Event Handlers
- 📦 Vite – instant dev server + optimized builds
- 🌙 Dark mode ready - use class ".dark"

## Requirements
* [Bun](https://bun.com/)
* [ox_lib](https://github.com/CommunityOx/ox_lib/releases)

## Getting Started

Fork and or clone this repository and place it directly
in your servers `reosurce` directory

### Installation

*Make sure you already have bun installed, if not [follow this](https://bun.com/docs/installation)*

Navigate to the `web` directory using any terminal you like
and type `bun install` and `bun run build` to build the project.

### Utilities (Web)

**useNui**

A wrapper around window event listener for handling NUI messages. There is no
need to call it in `onMounted` we already do it.

**Usage**
```ts
import {ref} from 'vue';

const open = ref(false);
useNui<boolean>('setVisibility', (show) => open.value = show);
```

**fetchNui**

Default `fetch` function but slightly customized. Makes a (POST)
request with event and data, which then needs to be registered with `RegisterNuiCallback`

**Usage**
```ts
// <ExpectedReturnData>
await fetchNui<boolean>('setVisibility', false)
```