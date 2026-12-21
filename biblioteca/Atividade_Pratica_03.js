const http = require('node:http'); // Importa o servidor HTTP
const fs = require('node:fs'); // Importa leitura de arquivos
const path = require('node:path'); // Importa caminhos
const rotas = { // Define os arquivos permitidos
 '/': ['index.html', 'text/html'], // Página inicial
 '/style.css': ['style.css', 'text/css'], // Estilos
 '/app.js': ['app.js', 'text/javascript'] // Script do navegador
}; // Encerra as rotas
http.createServer((req, res) => { // Cria o servidor
 const rota = rotas[req.url]; // Identifica o arquivo
 if (!rota || !Array.isArray(rota)) { // Verifica a rota
 res.writeHead(404); // Informa que não encontrou
 return res.end('Pagina nao encontrada'); // Encerra a resposta
 } // Encerra a condição
 fs.readFile(path.join(__dirname, rota[0]), (erro, dados) => { // Lê
 if (erro) { // Verifica falha de leitura
 res.writeHead(500); // Informa erro interno
 return res.end('Erro ao ler arquivo'); // Encerra a resposta
 } // Encerra a condição
 res.writeHead(200, {'Content-Type': rota[1] + '; charset=utf-8'}); // Tipo
 res.end(dados); // Envia o arquivo
 }); // Encerra a leitura
}).listen(8000, '0.0.0.0', () => { // Abre a porta 8000
 console.log('Servidor ativo na porta 8000'); // Mostra confirmação
}); // Encerra a configuração