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

Este projeto está configurado para deploy com Kamal em produção.

### Requisitos

- Servidor configurado com SSH e Docker instalado
- Registry Docker configurado (ex: Docker Hub, registry privado)

### Configuração

1. Configure as credenciais no `.env`:
```bash
GEMSERVER_USERNAME=seu_usuario
GEMSERVER_PASSWORD=sua_senha_segura
KAMAL_REGISTRY_PASSWORD=senha_do_registry
```

2. Ajuste o `config/deploy.yml` conforme necessário:
   - `servers.web.hosts`: Endereço do servidor
   - `proxy.host`: Domínio do servidor
   - `registry.server`: Endereço do registry Docker
   - `volumes`: Caminho para persistência das gems

### Deploy

```bash
# Primeiro deploy (configura tudo)
kamal setup

# Deploys subsequentes
kamal deploy
```

### Comandos úteis

```bash
# Ver logs do servidor
kamal logs

# Acessar shell no container
kamal shell

# Reiniciar o servidor
kamal app restart
```

### Volumes persistentes

As gems ficam armazenadas em `/home/fernandes/gemserver-data` no servidor (configurável em `config/deploy.yml`).

## Estrutura

- `config.ru` - Configuração do servidor Rack
- `Gemfile` - Dependências do projeto
- `Dockerfile` - Imagem Docker para produção
- `config/deploy.yml` - Configuração do Kamal
- `.kamal/secrets` - Gerenciamento de secrets (não commitar credenciais!)
- `data/` - Diretório local onde as gems são armazenadas (desenvolvimento)
