#!/bin/bash
# Instala o busybox (para garantir que o comando httpd exista)
apt-get update
apt-get install -y busybox

# Cria o arquivo index.html no diretório temporário
echo "<h1>Nova Versão Aplicada!</h1>" > /tmp/index.html

# Inicia o busybox httpd, servindo o diretório onde o HTML foi criado
nohup busybox httpd -f -p 8080 -h /tmp &
