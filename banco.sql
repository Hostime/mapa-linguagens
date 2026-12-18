-- ============================================================
-- banco.sql — cria a tabela e insere o conteúdo do mapa
-- ⚠️ HOSTINGER: apague as 2 linhas abaixo (CREATE DATABASE e USE).
--    O banco é criado pelo hPanel, não por SQL.
-- ⚠️ XAMPP/local: mantenha as 2 linhas.
-- Salve este arquivo em UTF-8.
-- ============================================================
CREATE DATABASE IF NOT EXISTS mapa_linguagens
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mapa_linguagens;

CREATE TABLE IF NOT EXISTS linguagens (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  nome       VARCHAR(60)  NOT NULL,
  emoji      VARCHAR(8)   NOT NULL DEFAULT '💻',
  categoria  ENUM('front','back','dados','protocolos','formatos','ferramentas') NOT NULL,
  oque       TEXT         NOT NULL,
  onde       TEXT         NOT NULL,
  nivel      VARCHAR(60)  NOT NULL,
  codigo     TEXT         NOT NULL,
  criado_em  TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_categoria (categoria)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO linguagens (nome, emoji, categoria, oque, onde, nivel, codigo) VALUES
('HTML','📄','front','Linguagem de marcação (não é programação). Define o que é cada elemento da página.','Todo site da internet; seu blog WordPress gera HTML no final.','Base — 2 a 3 dias','<h1>Casa Sustentável</h1>\n<p>Energia solar para casas pequenas.</p>\n<a href="/contato">Fale conosco</a>'),
('CSS','🎨','front','Linguagem de estilo. Controla cor, fonte, espaçamento e layout (grid e flexbox).','Aparência de qualquer site, temas WordPress, landing pages.','Base — 1 a 2 semanas','h1 {\n  color: #16a34a;\n  font-size: 32px;\n}\n.grid {\n  display: grid;\n  gap: 16px;\n}'),
('JavaScript','⚡','front','Linguagem de programação que roda no navegador. Faz a página reagir a cliques e dados.','Menus, formulários, pixels de anúncio, Google Analytics 4.','Primeira linguagem real — 1 a 2 meses','document.querySelector("#btn")\n  .addEventListener("click", () => {\n    alert("JavaScript em ação!");\n  });'),
('Python','🐍','back','Linguagem de servidor e de dados, com sintaxe simples.','IA e Ciência de Dados, automações, APIs com Django ou Flask, QGIS.','1 a 2 meses','import pandas as pd\n\ndados = pd.read_csv("blog.csv")\nprint(dados.head())'),
('Java','☕','back','Linguagem orientada a objetos, forte em sistemas corporativos.','APIs de bancos e grandes empresas com Spring Boot.','2 a 4 meses','public class Ola {\n  public static void main(String[] args) {\n    System.out.println("Olá, Blumenau!");\n  }\n}'),
('PHP','🐘','back','Linguagem de servidor que domina a web; a maior parte dos sites roda nela.','O WordPress inteiro é PHP — ou seja, o seu blog na Hostinger.','2 a 4 semanas','<?php\n$produto = "Estação solar";\necho "Produto: " . $produto;\n?>'),
('Node.js','🟢','back','JavaScript rodando no servidor, fora do navegador.','APIs rápidas, chatbots, aplicações em tempo real.','Depois do JavaScript','const http = require("http");\n\nhttp.createServer((req, res) => {\n  res.end("API no ar!");\n}).listen(3000);'),
('SQL','🔵','dados','Linguagem de consulta a bancos relacionais como MySQL e PostgreSQL.','Relatórios de vendas, estoque, cadastros. Base de qualquer sistema.','2 a 3 semanas','SELECT nome, preco\nFROM produtos\nWHERE preco > 100\nORDER BY preco DESC;'),
('NoSQL (MongoDB)','🍃','dados','Bancos não relacionais: guardam documentos flexíveis em vez de tabelas.','Big Data, catálogos variados, aplicações modernas.','Depois do SQL','db.produtos.find({ preco: { $gt: 100 } })'),
('HTTP / HTTPS','🌐','protocolos','Protocolo de conversa entre navegador e servidor. HTTPS é HTTP criptografado.','SEO técnico (301 e 404), segurança, Core Web Vitals.','Conceitos — 1 dia','GET /produto HTTP/1.1\nHost: casascomverde.com.br\n\n200 OK\n301 Moved Permanently\n404 Not Found\n500 Internal Server Error'),
('TCP / IP','📡','protocolos','Transporte da internet: quebra dados em pacotes e garante a entrega.','Redes internas de empresas, VPN, firewall, DNS, portas.','Conceitos — 1 semana','Cliente -> DNS -> IP 192.0.2.10\nPacotes TCP -> servidor\nPorta 443 = HTTPS'),
('JSON','📦','formatos','Formato leve de troca de dados entre front-end, back-end e APIs.','APIs, IA generativa, Analytics, configurações.','1 dia','{\n  "produto": "Kit solar",\n  "preco": 1499.90,\n  "emEstoque": true\n}'),
('XML','🗃️','formatos','Formato de marcação de dados, mais antigo e verboso que o JSON.','Feeds RSS, sitemap, nota fiscal eletrônica.','1 dia','<produto>\n  <nome>Kit solar</nome>\n  <preco>1499.90</preco>\n</produto>'),
('UTF-8','🔤','formatos','Codificação de caracteres que suporta acentos, emojis e todos os alfabetos.','Sem ele, "cão" aparece como "cÃ£o".','Conceito — 10 minutos','<meta charset="UTF-8">'),
('Git','🌿','ferramentas','Controle de versão: registra cada mudança e permite voltar atrás.','Portfólio no GitHub, trabalho em equipe, deploy.','1 semana','git add .\ngit commit -m "novo post sobre energia solar"\ngit push origin main'),
('Frameworks','🧩','ferramentas','Conjuntos prontos de código que aceleram o trabalho profissional.','React e Tailwind no front; Spring Boot, Django, Laravel e Express no back.','Depois da base','Front: React, Vue, Tailwind CSS\nBack:  Spring Boot (Java), Django (Python)\n       Laravel (PHP), Express (Node)');