# Gem Server Privado

Servidor RubyGems privado usando [Geminabox](https://github.com/geminabox/geminabox).

## Instalação

```bash
bundle install
```

## Configuração

Copie o arquivo `.env.example` para `.env` e configure suas credenciais:

```bash
cp .env.example .env
```

Edite o arquivo `.env` e altere as credenciais:

```
GEMSERVER_USERNAME=seu_usuario
GEMSERVER_PASSWORD=sua_senha_segura
```

## Como rodar o servidor

```bash
bundle exec puma config.ru -p 9292
```

O servidor estará disponível em `http://localhost:9292`

O servidor está protegido com autenticação básica. Use as credenciais definidas no arquivo `.env`.

## Como usar

### Fazer upload de uma gem

Acesse `http://localhost:9292` no navegador (você será solicitado a autenticar) e use a interface web para fazer upload de arquivos `.gem`.

Ou via linha de comando (com autenticação):

```bash
gem inabox sua-gem-0.1.0.gem --host http://usuario:senha@localhost:9292
```

### Configurar para usar o servidor privado

Adicione o servidor como source no seu Gemfile (com autenticação):

```ruby
source 'http://usuario:senha@localhost:9292'
```

Ou configure globalmente:

```bash
gem sources --add http://usuario:senha@localhost:9292/
```

### Instalar gems do servidor privado

```bash
gem install sua-gem --source http://usuario:senha@localhost:9292
```

**Nota de Segurança**: Em produção, use HTTPS para proteger as credenciais em trânsito. Nunca commite o arquivo `.env` no repositório.

## Deploy (com Kamal)

Este projeto já está configurado com Kamal. Para fazer deploy:

1. Configure seu arquivo `config/deploy.yml`
2. Execute:

```bash
kamal setup
kamal deploy
```

## Estrutura

- `config.ru` - Configuração do servidor Rack
- `Gemfile` - Dependências do projeto
- `data/` - Diretório onde as gems são armazenadas
