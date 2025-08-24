# Guia Rápido: Imagem Docker Jupyter

Este guia ensina como executar e acessar o JupyterLab usando a imagem Docker josehenriquejardim/jupyter.

## 1 - Executar o container

Se ainda não estiver rodando, use:

docker run -d -p 8888:8888 --name jupyter_test josehenriquejardim/jupyter:latest

Explicação dos parâmetros:
- -d → Executa o container em segundo plano (detached)
- -p 8888:8888 → Mapeia a porta 8888 do container para a máquina local
- --name jupyter_test → Nome do container

## 2 - Entrar no container com terminal livre

docker exec -it jupyter_test bash

- -it → Modo interativo com terminal  
- bash → Abre o shell do container  

## 3 - Listar servidores Jupyter e pegar o token

Dentro do container, execute:

jupyter lab list

Exemplo de saída:

http://127.0.0.1:8888/lab?token=9cab4301ae239bfa23b135a748f41a6e43e06fef563bf0bc :: /workspace

O token é a sequência após token=. Copie e cole no navegador para acessar o JupyterLab.

## Comandos úteis

Parar o container:
docker stop jupyter_test

Remover o container:
docker rm jupyter_test

Rodar novamente:
Repetir o passo 1

## Links úteis
- Docker Hub: https://hub.docker.com/
- JupyterLab Documentation: https://jupyter.org/
