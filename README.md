# 🗺️ Mapa das Linguagens — App Full-Stack

![Stack](https://img.shields.io/badge/Stack-PHP%208%20%7C%20MySQL%20%7C%20JS-0F172A?style=flat-square)
![Tipo](https://img.shields.io/badge/Tipo-API%20REST%20%2B%20Front--end-16A34A?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-blue?style=flat-square)

Aplicação full-stack que cataloga as linguagens e tecnologias da internet:
API REST em PHP, banco MySQL e front-end em JavaScript puro consumindo a
API via `fetch`.

## 🎯 O que é

Um catálogo interativo das linguagens da web (HTML, CSS, JS, PHP, Python,
Java, SQL, protocolos e formatos), onde o navegador consome uma API REST
própria. Projeto para praticar o ciclo completo: **banco → API → front-end**.

O repositório traz **duas abordagens do mesmo dado**, para comparar na prática:
- `index.html` + `api.php` → API REST (JSON) + renderização no cliente
- `lista.php` → renderização no servidor (modelo usado pelo WordPress)

## ✨ Funcionalidades

- API REST em PHP: endpoints **GET** (listar/filtrar) e **POST** (cadastrar)
- Filtro por categoria e busca **no servidor** (SQL)
- Front-end em JS vanilla: `fetch`, renderização dinâmica, debounce na busca
- Tema claro/escuro, copiar código, visualizador de JSON, layout responsivo
- Autenticação por token no endpoint de escrita
- Barra de status com código HTTP, latência e total de registros

## 🔒 Segurança

- **PDO + prepared statements** → previne SQL Injection
- **Escape de saída / textContent** → previne XSS
- Validação no servidor + token de escrita (`hash_equals`)
- Erro real vai para `error_log`; o cliente recebe mensagem genérica
- Credenciais isoladas em `config.php`

> ⚠️ Ambiente de demonstração: `config.php` usa `root` sem senha (padrão
> público do XAMPP) e o token de escrita é `mapa2026`. Em produção, use
> credenciais em variáveis de ambiente fora do Git e autenticação real.

## 🏗️ Arquitetura

Navegador (JS/fetch) → api.php (PHP 8 / PDO) → MySQL → JSON → tela

## 📂 Estrutura

    mapa/
    ├── index.html   # front-end (fetch, filtros, tema, formulário)
    ├── api.php      # API REST (GET/POST, validação, token)
    ├── lista.php    # versão server-side rendering
    ├── config.php   # conexão PDO
    └── banco.sql    # estrutura + dados (16 linguagens)

## 🚀 Como rodar (XAMPP)

1. Copie a pasta para `C:\xampp\htdocs\mapa`
2. Inicie **Apache** e **MySQL**
3. Importe `banco.sql` no phpMyAdmin — **uma única vez**
   (importar duas vezes duplica os registros)
4. Acesse:
   - SPA + API: `http://localhost/mapa/`
   - JSON puro: `http://localhost/mapa/api.php?cat=back`
   - Server-side: `http://localhost/mapa/lista.php`
5. Para testar o cadastro (POST), use o token **`mapa2026`** no formulário

## 🧠 Aprendizados

- Diferença entre front-end (navegador) e back-end (servidor)
- Diferença entre entregar **HTML pronto** e entregar **JSON** para o cliente
- Modelagem de banco e consultas SQL parametrizadas
- Consumo de API com `fetch` / `async-await` e tratamento por status HTTP
- Segurança básica de APIs web (OWASP)

## 👨‍💻 Autor

**Ederson Hostim** — Dev Web em formação (JS, PHP, MySQL)
🌐 [casascomverde.com.br](https://casascomverde.com.br) · 🐙 [GitHub](https://github.com/Hostime)
