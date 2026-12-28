> 🎬 **Built for a YuriDev video** — this app was created by [Skully (@skullfiredevil)](https://github.com/Skullfiredevil) as the third developer in YuriDev's "1 Hacker vs 4 Vibecoders" challenge, where a hacker and four developers each built a project under pressure. This was Skully's entry: a complete online-course platform with affiliate system, multi-role access (student / instructor / affiliate / admin), payments, coupons and withdrawals — Ruby on Rails 7.2 + PostgreSQL + Tailwind + Hotwire.
>
> 📺 YuriDev: https://www.youtube.com/@yurirdev

# Curso Afiliados - Plataforma de Cursos Online

Uma plataforma completa de cursos online com sistema de afiliados, gerenciamento de conteúdo, e múltiplos papéis de usuário.

## 🚀 Funcionalidades

### 🎓 Sistema de Cursos
- Catalogo de cursos com busca e filtros
- Estrutura modular com aulas em texto
- Sistema de matrículas e progresso
- Avaliações e comentários dos alunos
- Aulas de preview gratuitas

### 👥 Multi-Roles de Usuário
- **Aluno**: Visualizar cursos, matricular-se, assistir aulas
- **Instrutor**: Criar e gerenciar cursos, módulos e aulas
- **Afiliado**: Divulgar cursos e ganhar comissões
- **Administrador**: Gerenciar todo o sistema

### 💰 Sistema de Afiliados
- Links únicos de afiliado por curso
- Rastreamento de cliques e vendas
- Comissão de 20% sobre vendas
- Sistema de saques com aprovação
- Dashboard completo com estatísticas

### 💳 Sistema Financeiro
- Saldo de usuário para compras
- Cupons de desconto
- Sistema de transações
- Reembolsos (30 minutos)
- Saques de comissões

### 🔐 Controle de Acesso
- Autenticação com Devise
- Sistema de papéis com Rolify
- Autorização com Pundit
- Acesso baseado em múltiplos papéis

## 🛠️ Stack Tecnológico

- **Ruby on Rails 7.2**
- **PostgreSQL**
- **Tailwind CSS 3**
- **Hotwire (Turbo + Stimulus)**
- **Devise** (Autenticação)
- **Rolify** (Papéis)
- **Pundit** (Autorização)
- **ActiveStorage** (Upload de arquivos)
- **FriendlyId** (Slugs amigáveis)

## 📦 Instalação

1. Clone o repositório
```bash
git clone <repository-url>
cd curso_afiliados
```

2. Instale as dependências
```bash
bundle install
```

3. Configure o banco de dados
```bash
rails db:create
rails db:migrate
```

4. Popule o banco de dados
```bash
rails db:seed
```

5. Inicie o servidor
```bash
rails server
```

A aplicação estará disponível em `http://localhost:3000`

## 👤 Credenciais de Acesso

As contas de demonstração usam senhas fortes e diferentes entre si:

- **admin@demo.com** → `Admin!2026#Demo`
- **joao@demo.com** → `Instrutor!2026#Joao`
- **maria@demo.com** → `Instrutor!2026#Maria`
- **pedro@demo.com** → `Afiliado!2026#Pedro`
- **ana@demo.com** → `Afiliado!2026#Ana`
- **aluno1@demo.com** → `Aluno!2026#One`
- **aluno2@demo.com** → `Aluno!2026#Two`
- **multi@demo.com** → `Multi!2026#User`

### Usuários Disponíveis:

#### 🛡️ Administrador
- **Email**: `admin@demo.com`
- **Papéis**: `admin`
- **Acesso**: Painel administrativo completo

#### 👨‍🏫 Instrutores
- **Email**: `joao@demo.com`
- **Papéis**: `instrutor`
- **Acesso**: Criar e gerenciar cursos

- **Email**: `maria@demo.com`
- **Papéis**: `instrutor`
- **Acesso**: Criar e gerenciar cursos

#### 💼 Afiliados
- **Email**: `pedro@demo.com`
- **Papéis**: `afiliado`
- **Acesso**: Divulgar cursos e ganhar comissões

- **Email**: `ana@demo.com`
- **Papéis**: `afiliado`
- **Acesso**: Divulgar cursos e ganhar comissões

#### 👨‍🎓 Alunos
- **Email**: `aluno1@demo.com`
- **Papéis**: `aluno`
- **Acesso**: Visualizar e comprar cursos

- **Email**: `aluno2@demo.com`
- **Papéis**: `aluno`
- **Acesso**: Visualizar e comprar cursos

#### 🔄 Multi-Roles (Para Testes)
- **Email**: `multi@demo.com`
- **Papéis**: `aluno` + `afiliado` + `instrutor`
- **Acesso**: Todas as funcionalidades simultaneamente

## 🎮 Fluxos de Demonstração

### 👨‍🎓 Fluxo do Aluno
1. Login como `aluno1@demo.com`
2. Navegue pelo catálogo de cursos
3. Visualize detalhes dos cursos
4. Assista aulas de preview gratuitas
5. Compre um curso usando o saldo disponível
6. Acesse as aulas matriculadas
7. Deixe avaliações nos cursos

### 👨‍🏫 Fluxo do Instrutor
1. Login como `joao@demo.com`
2. Acesse o painel do instrutor
3. Visualize estatísticas dos cursos
4. Crie um novo curso com módulos e aulas
5. Faça upload de imagens e conteúdo
6. Gerencie matrículas e avaliações
7. Aprove saques de afiliados (se aplicável)

### 💼 Fluxo do Afiliado
1. Login como `pedro@demo.com`
2. Acesse o painel do afiliado
3. Copie links de afiliado dos cursos
4. Visualize estatísticas de cliques e vendas
5. Solicite saques das comissões
6. Acompanhe histórico de saques

### 🛡️ Fluxo do Administrador
1. Login como `admin@demo.com`
2. Acesse o painel administrativo
3. Gerencie usuários e papéis
4. Aprove/rejeite saques pendentes
5. Gerencie cursos e cupons
6. Visualize estatísticas gerais do sistema

### 🔄 Fluxo Multi-Roles
1. Login como `multi@demo.com`
2. Teste todas as funcionalidades simultaneamente
3. Verifique a navegação correta para cada papel
4. Confirme o acesso adequado em cada área

## 📊 Dados de Demonstração

O sistema vem pré-populado com:
- **8 usuários** com diferentes combinações de papéis
- **5 categorias** de cursos
- **4 cursos completos** com 8 módulos e 32 aulas
- **15 avaliações** com diferentes notas
- **3 matrículas** ativas
- **3 afiliados** com vendas e comissões
- **2 saques** pendentes
- **3 cupons** de desconto

## 🏗️ Estrutura do Projeto

```
app/
├── controllers/
│   ├── admin/          # Controllers administrativos
│   ├── affiliate/      # Controllers de afiliados
│   ├── instructor/     # Controllers de instrutores
│   └── aluno/          # Controllers de alunos
├── models/             # Models do ActiveRecord
├── policies/           # Políticas do Pundit
├── views/              # Views ERB com Tailwind CSS
└── mailers/            # Email templates

db/
├── migrate/            # Migrações do banco
└── seeds.rb            # Dados de demonstração

lib/
└── lesson_content_generator.rb  # Gerador de conteúdo

public/                 # Assets estáticos
```

## 🔧 Configurações Adicionais

### Variáveis de Ambiente
Configure as seguintes variáveis de ambiente se necessário:

```bash
# Configurações de email (opcional)
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USERNAME=seu_email@gmail.com
SMTP_PASSWORD=sua_senha

# Configurações de upload (opcional)
AWS_ACCESS_KEY_ID=sua_chave
AWS_SECRET_ACCESS_KEY=sua_chave_secreta
AWS_REGION=us-east-1
AWS_BUCKET=seu_bucket
```

### Desenvolvimento
- Use `rails console` para interagir com o banco
- Use `rails db:reset && rails db:seed` para recarregar dados
- Verifique os logs em `log/development.log`

## 📝 Licença

Este projeto é para fins educacionais e demonstrativos.

## 🤝 Contribuições

Contribuições são bem-vindas! Por favor, abra uma issue ou pull request.

---

**✅ APP COMPLETAMENTE CONSTRUÍDO E SEMEADO — Sistema multi-role totalmente funcional!**

**🎨 UI totalmente modernizada — parece um produto SaaS real!**
