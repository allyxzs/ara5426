# 🎒 ARA 5426 · Organizador · Rotina Escolar Infantil

[![CI](https://github.com/allyxzs/ara5426/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5426/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5426/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5426/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5426/)

## Sobre
Agent local-first e trilíngue para **Rotina Escolar Infantil** no papel de **Organizador**. Organize convidados, confirmações, mesas e responsabilidades.

- 🎒 Primeiros passos em rotina escolar infantil
- 🎒 Rotina de rotina escolar infantil
- 🎒 Erros comuns em rotina escolar infantil
- 🎒 Revisão de rotina escolar infantil

## Print
![ARA 5426 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5426 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Nenhum dado de crianças sai deste aparelho; conteúdo educativo seguindo segurança infantil.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5426.cr` with specs in `spec/ara5426_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
