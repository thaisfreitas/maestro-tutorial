// Usado por flows/extras/92_dados_com_javascript.yaml
// Tudo que for gravado em "output" fica disponível no fluxo como ${output.<nome>}
const paises = ['Brazil', 'Portugal', 'Argentina', 'Japan', 'Canada'];
output.pais = paises[Math.floor(Math.random() * paises.length)];
