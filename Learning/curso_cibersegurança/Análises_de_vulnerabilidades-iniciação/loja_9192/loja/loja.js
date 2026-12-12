// Loja de treino — UFCD 9192.
//
// Este ficheiro faz a loja funcionar DENTRO DO TEU NAVEGADOR, sem servidor e sem
// Internet. Numa loja verdadeira este trabalho era feito pelo servidor, com o código
// PHP da pasta «codigo»; aqui faz o mesmo, com os mesmos defeitos, para os poderes ver.
// Não é para ler nesta unidade: o código que se lê está na pasta «codigo».

const ARTIGOS = [
  { numero: 1, nome: "Auscultadores sem fios", preco: "89,00 €" },
  { numero: 2, nome: "Teclado", preco: "29,90 €" },
  { numero: 3, nome: "Rato", preco: "14,50 €" }
];

const CLIENTES = {
  "1": { nome: "Carlos Mendes", email: "carlos.mendes@correio.example", morada: "Rua das Oliveiras, 4, Braga", nif: "000 000 001" },
  "2": { nome: "Beatriz Rocha", email: "beatriz.rocha@correio.example", morada: "Avenida Central, 88, Coimbra", nif: "000 000 002" },
  "3": { nome: "Ana Lopes", email: "ana.lopes@correio.example", morada: "Rua do Mercado, 15, Porto", nif: "000 000 003" },
  "4": { nome: "Daniel Sousa", email: "daniel.sousa@correio.example", morada: "Travessa do Sol, 7, Faro", nif: "000 000 004" },
  "5": { nome: "Eva Martins", email: "eva.martins@correio.example", morada: "Largo da Fonte, 2, Lisboa", nif: "000 000 005" }
};

const COMENTARIOS = [
  { autor: "Carlos", texto: "Chegou em dois dias. Recomendo." },
  { autor: "Beatriz", texto: "O som é <b>muito</b> bom." },
  { autor: "Daniel", texto: "A bateria dura um dia inteiro." }
];

// A "tabela de utilizadores". Numa loja verdadeira estaria numa base de dados.
const UTILIZADORES = [
  { id: 3, utilizador: "ana", password: "segredo123", perfil: "cliente" },
  { id: 9, utilizador: "admin", password: "Tr0v0ada!2026", perfil: "administrador" }
];

// Simula a execução de uma consulta à base de dados: devolve a primeira linha que
// satisfaz a condição WHERE. É a mesma lógica de um motor de SQL, no mínimo que chega
// para mostrar a injeção: as plicas da entrada entram na condição, e um -- comenta o
// resto. Não é um motor a sério — é o suficiente para se VER o efeito no navegador.
function consultaDevolveLinha(where, linhas) {
  var cond = where;
  var corte = cond.indexOf("--");
  if (corte >= 0) cond = cond.slice(0, corte);      // o -- comenta o resto da linha
  cond = cond.trim();
  function valor(op, linha) {
    op = op.trim();
    if (op.charAt(0) === "'") return op.replace(/^'/, "").replace(/'$/, "");
    if (op === "utilizador") return linha.utilizador;
    if (op === "password") return linha.password;
    return op;
  }
  function fator(f, linha) {
    var p = f.split("=");
    if (p.length < 2) return false;
    return valor(p[0], linha) === valor(p.slice(1).join("="), linha);
  }
  return linhas.find(function (linha) {
    return cond.split(/ OR /i).some(function (termo) {
      return termo.split(/ AND /i).every(function (f) { return fator(f, linha); });
    });
  });
}

function paginaLogin() {
  var botao = document.getElementById("entrar");
  botao.addEventListener("click", function () {
    var u = document.getElementById("utilizador").value;
    var p = document.getElementById("password").value;
    // a consulta é montada COLANDO o que a pessoa escreveu (como no login.php)
    var sql = "SELECT * FROM utilizadores WHERE utilizador = '" + u +
              "' AND password = '" + p + "'";
    document.getElementById("sql").textContent = sql;
    var where = sql.slice(sql.indexOf("WHERE ") + 6);
    var linha = consultaDevolveLinha(where, UTILIZADORES);
    var r = document.getElementById("resultado");
    if (linha) {
      r.className = "aviso";
      r.textContent = "Entraste como " + linha.utilizador + " (" + linha.perfil + ").";
    } else {
      r.className = "";
      r.textContent = "Utilizador ou password incorretos.";
    }
  });
}

function parametro(nome) {
  return new URLSearchParams(location.search).get(nome);
}

function euros(numero) {
  return numero.toFixed(2).replace(".", ",") + " €";
}

// ------------------------------------------------------------ página inicial
function paginaInicio() {
  const lista = document.getElementById("artigos");
  ARTIGOS.forEach(function (a) {
    const cartao = document.createElement("div");
    cartao.className = "artigo";
    cartao.innerHTML = "<h3></h3><p class='preco'></p>" +
      "<a href='produto.html'>Ver comentários</a><br><br><button>Adicionar ao carrinho</button>";
    cartao.querySelector("h3").textContent = a.nome;
    cartao.querySelector(".preco").textContent = a.preco;
    // O preço vai para o carrinho tal como está ESCRITO NA PÁGINA neste momento.
    cartao.querySelector("button").addEventListener("click", function () {
      const escrito = cartao.querySelector(".preco").textContent;
      const preco = parseFloat(escrito.replace("€", "").trim().replace(",", "."));
      location.href = "carrinho.html?artigo=" + encodeURIComponent(a.nome) +
                      "&preco=" + preco + "&quantidade=1";
    });
    lista.appendChild(cartao);
  });
}

// ------------------------------------------------------------ pesquisa (como o pesquisa.php)
function paginaPesquisa() {
  const termo = parametro("q") || "";
  // O termo pesquisado volta ao ecrã tal como foi escrito — como nas linhas 9 e 12 do pesquisa.php.
  document.getElementById("titulo").innerHTML = "Resultados para: " + termo;
  document.getElementById("caixa").innerHTML =
    "<input type='text' name='q' value='" + termo + "'> <input type='submit' value='Pesquisar'>";
  const lista = document.getElementById("resultados");
  ARTIGOS.filter(function (a) {
    return a.nome.toLowerCase().includes(termo.toLowerCase());
  }).forEach(function (a) {
    const li = document.createElement("li");
    li.textContent = a.nome + " — " + a.preco;
    lista.appendChild(li);
  });
  if (!lista.children.length) {
    lista.innerHTML = "<li>Nenhum artigo.</li>";
  }
}

// ------------------------------------------------------------ perfil (como o perfil.php)
function paginaPerfil() {
  const id = parametro("id");
  if (id === null) {
    location.replace("perfil.html?id=3");
    return;
  }
  const cliente = CLIENTES[id];
  const zona = document.getElementById("perfil");
  if (!cliente) {
    zona.textContent = "Não existe nenhum cliente com o número " + id + ".";
    return;
  }
  // O número vem do endereço e nunca é comparado com quem tem a sessão iniciada.
  const novo = parametro("novo_email");
  if (novo) {
    cliente.email = novo;
  }
  zona.innerHTML = "<h2></h2><p class='email'></p><p class='morada'></p><p class='nif'></p>";
  zona.querySelector("h2").textContent = "Perfil de " + cliente.nome;
  zona.querySelector(".email").textContent = "Email: " + cliente.email;
  zona.querySelector(".morada").textContent = "Morada: " + cliente.morada;
  zona.querySelector(".nif").textContent = "NIF: " + cliente.nif;
  document.getElementById("campo-id").value = id;

  const mensagens = document.getElementById("mensagens");
  if (novo) {
    mensagens.innerHTML += "<p class='aviso'></p>";
    mensagens.lastChild.textContent = "Email alterado para " + novo;
  }
  if (parametro("accao") === "apagar") {
    mensagens.innerHTML += "<p class='aviso'>Conta apagada.</p>";
  }
}

// ------------------------------------------------------------ carrinho (como o carrinho.js)
function totalDoCarrinho(linhas) {
  let total = 0;
  linhas.forEach(function (l) {
    total = total + l.preco * l.quantidade;
  });
  return total;
}

function paginaCarrinho() {
  const artigo = parametro("artigo");
  const zona = document.getElementById("carrinho");
  if (!artigo) {
    zona.textContent = "O carrinho está vazio. Volta à página inicial e escolhe um artigo.";
    document.getElementById("finalizar").style.display = "none";
    return;
  }
  const linhas = [{ nome: artigo, preco: parseFloat(parametro("preco")),
                    quantidade: parseInt(parametro("quantidade"), 10) }];
  const total = totalDoCarrinho(linhas);
  zona.innerHTML = "<p class='linha'></p><p class='preco'></p>";
  zona.querySelector(".linha").textContent =
    linhas[0].quantidade + " × " + linhas[0].nome + " — " + euros(linhas[0].preco);
  zona.querySelector(".preco").textContent = "Total: " + euros(total);
  document.getElementById("finalizar").addEventListener("click", function () {
    const enviado = document.getElementById("enviado");
    enviado.style.display = "block";
    enviado.textContent = "Simulação: esta loja não tem servidor e não envia nada.\n"
      + "Numa loja a sério, o navegador enviaria:\nPOST /api/encomenda\n\ntotal=" + total;
  });
}

// ------------------------------------------------------------ produto (como o comentarios.js)
function paginaProduto() {
  const filtro = decodeURIComponent(window.location.hash.slice(1));
  document.getElementById("filtro-activo").innerHTML = "A mostrar: " + filtro;
  const lista = document.getElementById("comentarios");
  lista.innerHTML = "";
  COMENTARIOS.forEach(function (c) {
    lista.innerHTML += "<li><b>" + c.autor + "</b>: " + c.texto + "</li>";
  });
  window.addEventListener("hashchange", function () { location.reload(); });
}

// ------------------------------------------------------------ fotografia (como o upload.php)
function paginaFotografia() {
  document.getElementById("enviar").addEventListener("click", function () {
    const ficheiro = document.getElementById("foto").files[0];
    const resposta = document.getElementById("resposta");
    if (!ficheiro) {
      resposta.textContent = "Escolhe primeiro um ficheiro.";
      return;
    }
    // Aceita pelo tipo que o navegador declara, como a linha 9 do upload.php.
    if (ficheiro.type == "image/jpeg") {
      resposta.textContent = "Ficheiro guardado em /var/www/html/imagens/" + ficheiro.name;
    } else {
      resposta.textContent = "Apenas são aceites imagens JPEG.";
    }
  });
}

const PAGINAS = { inicio: paginaInicio, pesquisa: paginaPesquisa, perfil: paginaPerfil, login: paginaLogin,
                  carrinho: paginaCarrinho, produto: paginaProduto, fotografia: paginaFotografia };
PAGINAS[document.body.dataset.pagina]();
