# ✍️ Sua pasta de prática

Tudo o que **você** digitar durante a aula fica aqui. A pasta `flows/` tem as versões de referência (o gabarito): se travar, rode o arquivo de lá e compare com o seu.

| Bloco | Crie | Gabarito |
|---|---|---|
| 4 · Primeiro fluxo | `pratica/01_abrir_app.yaml` | [`flows/01_abrir_app.yaml`](../flows/01_abrir_app.yaml) |
| 6 · Busca | `pratica/02_buscar_artigo.yaml` | [`flows/02_buscar_artigo.yaml`](../flows/02_buscar_artigo.yaml) |
| 8 · Desafio | `pratica/04_desafio.yaml` | [`flows/desafio/solucao/`](../flows/desafio/solucao/desafio_solucao.yaml) |

```bash
maestro test pratica/01_abrir_app.yaml     # um arquivo
maestro test pratica/                      # todos os seus fluxos
maestro check-syntax pratica/01_abrir_app.yaml   # confere o YAML sem rodar
```

> Para reaproveitar os subfluxos do projeto a partir daqui, o caminho é relativo **a este arquivo**:
> `- runFlow: ../flows/subflows/abrir_app_limpo.yaml`
