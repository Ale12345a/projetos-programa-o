// Loja de treino — carrinho de compras.

function totalDoCarrinho(linhas) {
  let total = 0;
  linhas.forEach(function (l) {
    total = total + l.preco * l.quantidade;
  });
  return total;
}

function finalizar() {
  const total = totalDoCarrinho(JSON.parse(localStorage.getItem("carrinho")));
  fetch("/api/encomenda", {
    method: "POST",
    credentials: "include",
    headers: { "Content-Type": "application/x-www-form-urlencoded" },
    body: "total=" + total
  });
}

localStorage.setItem("token_sessao", document.cookie);

//Linhas 6 e 12 O total é o preço vezes a quantidade de cada artigo. Os dois vêm do localStorage: do computador do cliente, que os muda na consola.
//Linha 17 Vai só total= e o número. Não vão os artigos nem as quantidades: o servidor nem tem com que recalcular.
//Linha 15 credentials: "include" faz o navegador juntar o cookie de sessão da Ana: é por ele que o servidor sabe quem paga.
//Linha 21 Copia o cookie de sessão para o localStorage, que qualquer script da página lê. Sem HttpOnly (sessão 2), um XSS (sessão 3) levava-o.
