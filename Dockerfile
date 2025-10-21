
FROM ruby:3.3

# Define diretório da app
WORKDIR /app

# Instala dependências do sistema
RUN apt-get update -qq && apt-get install -y build-essential libpq-dev nodejs

# Copia os arquivos de dependências
COPY Gemfile Gemfile.lock ./

# Instala gems
RUN gem install bundler && bundle install


COPY . .

# Adiciona o entrypoint
ENTRYPOINT ["./entrypoint.sh"]

# Expõe a porta padrão do Rails
EXPOSE 3000

# Comando padrão
CMD ["bin/rails", "server", "-b", "0.0.0.0"]
