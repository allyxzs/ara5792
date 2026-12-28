# 🖼️ ARA 5792 · Cronista · Exposiciones de Memoria

[![CI](https://github.com/allyxzs/ara5792/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5792/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5792/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5792/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5792/)

## Acerca de
Agente local-first y trilingüe para **Exposiciones de Memoria** en el rol de **Cronista**. Conduce el día: guion, bienvenida y plan B.

- 🖼️ Fundamentos de exposiciones de memoria
- 🖼️ Plan semanal de exposiciones de memoria
- 🖼️ Lista de verificación de exposiciones de memoria
- 🖼️ Notas de exposiciones de memoria

## Captura
![ARA 5792 screenshot](docs/screenshot.png)

## Demostración
![ARA 5792 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: guarda los originales y respeta la privacidad y los derechos sobre archivos familiares.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5792.cr` with specs in `spec/ara5792_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
