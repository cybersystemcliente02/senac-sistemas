const form = document.querySelector('#formulario'); // Busca o formulário
const livro = document.querySelector('#livro'); // Busca o título
const autor = document.querySelector('#autor'); // Busca o autor
const tabela = document.querySelector('#catalogo'); // Busca a tabela
const msg = document.querySelector('#mensagem'); // Busca o aviso
form.addEventListener('submit', (evento) => { // Ao enviar o formulário
 evento.preventDefault(); // Impede recarregar a página
 const titulo = livro.value.trim(); // Lê e limpa o título
 const nome = autor.value.trim(); // Lê e limpa o autor
 if (!titulo || !nome) { // Verifica campos vazios
 msg.textContent = 'Preencha os dois campos.'; // Exibe aviso
 return; // Interrompe o cadastro
 } // Encerra a condição
 const linha = tabela.insertRow(); // Cria uma linha
 linha.insertCell().textContent = titulo; // Insere o título
 linha.insertCell().textContent = nome; // Insere o autor
 msg.textContent = 'Livro cadastrado com sucesso!'; // Confirma
 form.reset(); // Limpa os campos
}); // Encerra o evento