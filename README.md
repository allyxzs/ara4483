# 🎤 ARA 4483 · Guide · Spoken Word & Slam

[![CI](https://github.com/allyxzs/ara4483/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4483/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4483/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4483/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4483/)

## About
A local-first, trilingual reading agent for **Spoken Word & Slam** in the **Guide** role. Record moments and build the retrospective.

- 🎤 Performance notes
- 🎤 Three-minute piece
- 🎤 Mic check
- 🎤 Audience feedback

## Screenshot
![ARA 4483 screenshot](docs/screenshot.png)

## Demo
![ARA 4483 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. Educational tool only: it does not reproduce protected texts beyond brief quotes you add yourself.

## Development
Crystal is the primary language: the tested core lives in `src/ara4483.cr` with specs in `spec/ara4483_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
