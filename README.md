# Papelaria Flutter

Aplicativo Flutter que consome uma API REST e executa o CRUD (listar, cadastrar,
alterar e excluir) do recurso **material**: `nome` (String), `marca` (String) e
`estoque` (int). O `id` é gerado pela API e preservado em edição e exclusão.

## URL-base utilizada

`http://10.0.2.2:3000/materiais` (emulador Android)

| Plataforma | URL |
|---|---|
| Emulador Android | `http://10.0.2.2:3000/materiais` |
| iOS / Web / Desktop | `http://localhost:3000/materiais` |
| Dispositivo físico | trocar o host pelo IP do computador em `lib/services/material_service.dart` |

O host é escolhido automaticamente em `MaterialService.baseUrl`.

## Endpoints consumidos

- `GET /materiais` — lista os materiais
- `POST /materiais` — cadastra (`{"nome": "...", "marca": "...", "estoque": 12}`)
- `PUT /materiais/:id` — atualiza
- `DELETE /materiais/:id` — remove (com confirmação)

## Como executar

1. Deixe a API rodando na porta 3000.
2. `flutter pub get`
3. `flutter run`

## Estrutura

- `lib/main.dart` — listagem, edição, exclusão e mensagens de erro
- `lib/cadastro_produto_page.dart` — formulário de cadastro/edição
- `lib/material.dart` — modelo `Produto` (`fromJson` / `toJson`)
- `lib/services/material_service.dart` — chamadas HTTP
