// Loja de treino — comentários dos artigos.

const filtro = decodeURIComponent(window.location.hash.slice(1));

document.getElementById("filtro-activo").innerHTML = "A mostrar: " + filtro;

function mostrarComentarios(comentarios) {
  const lista = document.getElementById("comentarios");
  lista.innerHTML = "";
  comentarios.forEach(function (c) {
    lista.innerHTML += "<li><b>" + c.autor + "</b>: " + c.texto + "</li>";
  });
}

fetch("/api/comentarios?produto=" + location.search.split("=")[1])
  .then(function (r) { return r.json(); })
  .then(mostrarComentarios);

const prefs = localStorage.getItem("prefs_ordenacao");
if (prefs) {
  eval("ordenar_" + prefs + "()");
}

//origem - location.hash, c.autor e c.texto (dados recebidos da API), localStorage.getItem("prefs_ordenacao")
//destino - innerHTML de filtro-activo, lista.innerHTML, eval()
//Conclusão: existem potenciais vulnerabilidades de DOM XSS através de innerHTML e execução de código através de eval().
//As linhas que deves investigar são:
//const filtro = decodeURIComponent(window.location.hash.slice(1));
//document.getElementById("filtro-activo").innerHTML = "A mostrar: " + filtro;
//lista.innerHTML += "<li><b>" + c.autor + "</b>: " + c.texto + "</li>";
//eval("ordenar_" + prefs + "()");
