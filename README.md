# Server Database

Este diretório contém as configurações e scripts necessários para gerenciar o banco de dados MongoDB do projeto.

## Estrutura

```
server-database/
├── mongodb/                 # Configurações específicas do MongoDB
│   ├── docker-compose.yml  # Orquestração dos containers MongoDB
│   ├── mongo.config.sh     # Script de configuração do MongoDB
│   ├── restart.sh          # Script para reiniciar o serviço
│   └── up.sh              # Script para inicializar o serviço
├── helpers/                # Scripts auxiliares
│   └── docker-login.sh    # Script para autenticação no Docker
├── stop.sh                # Script para parar todos os serviços
├── up.sh                  # Script principal para inicializar
└── README.md              # Este arquivo
```

## Funcionalidades

### MongoDB

- **Containerização**: Configuração completa do MongoDB usando Docker
- **Persistência**: Volumes configurados para manter dados entre reinicializações
- **Rede**: Configuração de rede isolada para comunicação segura
- **Backup**: Integração com sistema de backup automatizado

### Scripts de Gerenciamento

- **up.sh**: Inicializa todos os serviços de banco de dados
- **stop.sh**: Para todos os serviços de forma segura
- **restart.sh**: Reinicia os serviços sem perda de dados
- **mongo.config.sh**: Configurações específicas do MongoDB

## Como Usar

### Inicializar o banco de dados

```bash
./up.sh
```

### Parar o banco de dados

```bash
./stop.sh
```

### Reiniciar o banco de dados

```bash
cd mongodb
./restart.sh
```

## Dependências

- Docker
- Docker Compose
- Scripts de autenticação configurados

## Segurança

- Configurações sensíveis são gerenciadas através de variáveis de ambiente
- Rede isolada para comunicação entre containers
- Volumes persistentes para dados críticos
- Scripts de autenticação para acesso seguro

## Monitoramento

Os logs dos serviços podem ser acessados através dos comandos Docker padrão:

```bash
docker logs <container_name>
```

## Backup

O sistema de backup está integrado e configurado para executar automaticamente, mantendo a integridade dos dados do banco de dados.
