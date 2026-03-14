# Use uma imagem base Node.js
FROM node:20-slim

# Crie e defina o diretório de trabalho no contêiner
WORKDIR /app

# Copie os arquivos de dependência do projeto
COPY package*.json ./

# Instale as dependências do Node.js
RUN npm install

# Copie o restante do código-fonte do aplicativo
COPY . .

# Expõe a porta que o aplicativo Node.js escutará
EXPOSE 8080

# Comando para iniciar o aplicativo quando o contêiner for executado
CMD [ "npm", "start" ]
