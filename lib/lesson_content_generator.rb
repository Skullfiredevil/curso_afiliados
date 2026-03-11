module LessonContentGenerator
  def self.generate_lesson_content(course_index, module_index, lesson_index)
    contents = [
      # Rails Course - Module 1
      [
        "Introdução ao Ruby on Rails

Ruby on Rails é um framework web de código aberto escrito em linguagem Ruby que segue o padrão Model-View-Controller (MVC). Nesta aula, vamos explorar os conceitos fundamentais do Rails e entender por que ele se tornou tão popular no desenvolvimento de aplicações web.

O Rails foi criado por David Heinemeier Hansson em 2004 e desde então tem evoluído continuamente. A filosofia do Rails é baseada em convenções sobre configurações, o que significa que o framework faz muitas suposições sobre como você quer fazer as coisas, permitindo que você escreva menos código e seja mais produtivo.

Vamos começar entendendo a estrutura de um projeto Rails. Quando você cria uma nova aplicação Rails, o framework gera uma estrutura de diretórios bem organizada que separa responsabilidades diferentes. Isso ajuda a manter seu código organizado e fácil de manter.

O Rails também vem com muitas ferramentas integradas que facilitam o desenvolvimento web, como um servidor web de desenvolvimento, um console interativo, geradores de código, e muito mais. Essas ferramentas ajudam os desenvolvedores a serem mais produtivos e a focar na lógica de negócio da aplicação.

Nesta primeira aula, vamos instalar o Rails, criar nossa primeira aplicação, e entender a estrutura básica do projeto. Também vamos configurar nosso ambiente de desenvolvimento e garantir que tudo esteja funcionando corretamente antes de prosseguirmos para os próximos módulos.

Ao final desta aula, você terá uma compreensão sólida do que é Ruby on Rails, por que ele é tão popular, e estará pronto para começar a construir sua primeira aplicação web usando este poderoso framework.",

        "Conceitos Básicos do MVC

O padrão Model-View-Controller (MVC) é fundamental para entender como o Rails organiza o código. Nesta aula, vamos mergulhar profundamente em cada componente do MVC e entender como eles trabalham juntos para criar aplicações web robustas e manuteníveis.

O Model representa os dados e a lógica de negócio da sua aplicação. No Rails, os models são classes Ruby que herdam de ApplicationRecord e se conectam ao banco de dados através do Active Record. Eles são responsáveis por validar dados, realizar consultas ao banco de dados, e implementar regras de negócio.

A View é responsável pela apresentação dos dados ao usuário. No Rails, as views são templates HTML com código Ruby embutido (ERB) que permitem exibir dados dinâmicos. As views devem ser mantidas o mais simples possível, contendo principalmente lógica de apresentação.

O Controller atua como intermediário entre o Model e a View. Ele recebe requisições HTTP, interage com os models para obter ou modificar dados, e então renderiza as views apropriadas. Os controllers no Rails são classes Ruby que herdam de ApplicationController.

O fluxo de uma requisição no Rails segue um padrão bem definido: quando um usuário faz uma requisição, o router do Rails determina qual controller e action devem ser chamados, o controller interage com os models conforme necessário, e finalmente renderiza uma view com os dados.

Vamos criar nosso primeiro controller, model e view para entender na prática como esses componentes interagem. Também vamos explorar as convenções do Rails que tornam o desenvolvimento mais rápido e consistente."
      ],
      
      # Rails Course - Module 2
      [
        "Técnicas Avançadas de Routing

O sistema de routing do Rails é uma das suas características mais poderosas. Nesta aula, vamos explorar técnicas avançadas de routing que permitirão criar URLs limpas, RESTful, e fáceis de manter para suas aplicações web.

O router do Rails mapeia URLs para actions específicas dos controllers, seguindo as convenções REST. Vamos entender como funciona o resources routing, que gera automaticamente todas as rotas RESTful para um resource. Isso inclui rotas para index, show, new, create, edit, update, e destroy.

Além do routing básico, vamos explorar recursos mais avançados como nested resources, member routes, collection routes, e namespace routes. Nested resources permitem expressar relacionamentos entre models na URL, como /posts/1/comments para comentários de um post específico.

Member routes são rotas que se aplicam a um resource específico, enquanto collection routes se aplicam à coleção inteira. Vamos ver quando usar cada tipo e como implementá-los corretamente.

Namespace routes permitem organizar controllers em módulos diferentes, como /admin/users para um controller de administração. Isso é útil para criar áreas diferentes na sua aplicação com funcionalidades específicas.

Também vamos aprender sobre constraints no routing, que permitem restringir quando uma rota corresponde com base em parâmetros como subdomínios, formato de resposta, ou outras condições customizadas.

Ao final desta aula, você será capaz de criar sistemas de routing complexos e bem organizados para suas aplicações Rails, seguindo as melhores práticas e convenções da comunidade.",

        "Projeto Prático: Blog Completo

Nesta aula final, vamos aplicar tudo o que aprendemos construindo um sistema de blog completo do zero. Este projeto prático consolidará todos os conceitos que vimos nas aulas anteriores e demonstrará como construir uma aplicação Rails real e funcional.

Vamos começar planejando a estrutura do nosso blog: teremos posts, comentários, categorias, e usuários. Cada um desses será um model com seus próprios controllers e views. Também implementaremos autenticação de usuários para permitir que apenas usuários logados possam criar posts.

Os posts terão título, conteúdo, categoria, e serão associados a um autor. Vamos implementar validações robustas para garantir a integridade dos dados e usar callbacks para automatizar tarefas como gerar slugs a partir dos títulos.

Os comentários serão associados aos posts e terão conteúdo e autor. Vamos implementar relacionamentos polimórficos para permitir que outros models também recebam comentários no futuro, demonstrando a flexibilidade do Rails.

As categorias organizarão os posts e terão nome e descrição. Vamos criar uma interface administrativa para gerenciar categorias e implementar um sistema de tags para facilitar a navegação.

Na parte de controllers, vamos implementar todas as actions RESTful para cada resource, incluindo busca, paginação, e ordenação. Também vamos criar APIs JSON para permitir integração com aplicações frontend.

Na parte de views, vamos criar layouts responsivos usando Tailwind CSS, implementar formulários com validação no cliente, e usar partials para reutilizar código. Também vamos adicionar interatividade com Turbo e Stimulus.

Ao final, teremos um blog completo com autenticação, CRUD completo para todos os resources, busca avançada, e uma interface moderna e responsiva. Este projeto servirá como base para seus próprios projetos futuros."
      ],
      
      # Marketing Course - Module 1
      [
        "Introdução ao Marketing de Conteúdo

Marketing de conteúdo é uma estratégia fundamental no mundo digital moderno. Nesta aula, vamos explorar o que é marketing de conteúdo, por que ele é tão importante, e como começar a desenvolver uma estratégia eficaz para sua marca ou negócio.

Marketing de conteúdo é o processo de criar e distribuir conteúdo valioso, relevante e consistente para atrair e reter um público-alvo claramente definido e, ultimately, impulsionar ações lucrativas dos clientes. Diferente do marketing tradicional, que interrompe o público com mensagens promocionais, o marketing de conteúdo oferece valor antes de pedir qualquer coisa em troca.

O marketing de conteúdo funciona porque constrói confiança e autoridade. Quando você fornece informações úteis e relevantes consistentemente, seu público começa a ver você como uma autoridade em seu nicho. Isso cria uma relação de confiança que, eventualmente, leva a conversões.

Vamos explorar os diferentes tipos de conteúdo que você pode criar: posts de blog, vídeos, podcasts, infográficos, e-books, webinars, e muito mais. Cada tipo de conteúdo tem seus próprios pontos fortes e é adequado para diferentes estágios da jornada do cliente.

Também vamos discutir como identificar seu público-alvo e entender suas necessidades, dores e desejos. Essa compreensão é fundamental para criar conteúdo que realmente ressoe com seu público e forneça valor real.

Nesta aula, vamos também estabelecer os fundamentos para criar uma estratégia de conteúdo alinhada com seus objetivos de negócio, seja aumentar a conscientização da marca, gerar leads, nutrir prospects, ou converter clientes.",

        "Conceitos Básicos de Redes Sociais

As redes sociais se tornaram parte indispensável do marketing de conteúdo moderno. Nesta aula, vamos entender como as diferentes plataformas funcionam e como criar conteúdo específico para cada uma delas, maximizando seu alcance e engajamento.

Cada rede social tem suas próprias características, público, e tipo de conteúdo que funciona melhor. Facebook é excelente para construir comunidades e compartilhar conteúdo mais longo. Instagram é visual e funciona bem com imagens de alta qualidade e vídeos curtos. Twitter é ideal para atualizações rápidas e conversas em tempo real. LinkedIn é focado em profissionais e negócios. TikTok é para vídeos curtos e criativos.

Vamos explorar como criar conteúdo nativo para cada plataforma, adaptando sua mensagem e formato para as expectativas dos usuários de cada rede. Isso inclui entender as especificações técnicas de cada plataforma, como dimensões de imagem, duração de vídeo, e melhores horários para postar.

O conceito de funil de conteúdo nas redes sociais é crucial: conteúdo de topo de funil para atrair novos seguidores, conteúdo de meio de funil para nutrir relacionamentos, e conteúdo de fundo de funil para converter seguidores em clientes.

Também vamos discutir a importância da consistência e frequência nas redes sociais. Manter um calendário de conteúdo consistente ajuda a manter seu público engajado e constrói momentum ao longo do tempo.

Vamos aprender sobre métricas importantes em redes sociais: alcance, engajamento, cliques, conversões, e como usar essas métricas para otimizar sua estratégia continuamente."
      ],
      
      # Marketing Course - Module 2
      [
        "Técnicas Avançadas de Criação de Conteúdo Viral

Criar conteúdo viral é o sonho de todo profissional de marketing, mas existe ciência por trás do que faz o conteúdo se espalhar rapidamente. Nesta aula, vamos explorar as técnicas avançadas para criar conteúdo que tem potencial de se tornar viral e maximizar seu alcance orgânico.

O conteúdo viral geralmente evoca emoções fortes. Pesquisas mostram que conteúdo que evoca admiração, raiva, ansiedade ou humor tem mais chances de ser compartilhado. Vamos entender como incorporar esses elementos emocionais em seu conteúdo de forma autêntica e estratégica.

O storytelling é uma ferramenta poderosa para criar conteúdo memorável e compartilhável. Vamos aprender as estruturas narrativas eficazes que prendem a atenção do público e os incentivam a compartilhar sua história com outros.

O timing e o contexto são cruciais para o sucesso viral. Vamos explorar como identificar tendências emergentes e aproveitar o momento certo para publicar conteúdo relevante e oportuno.

A formatagem do conteúdo também desempenha um papel importante. Vamos discutir como criar títulos irresistíveis, usar imagens impactantes, e estruturar seu conteúdo para máxima legibilidade e compartilhamento.

Vamos também explorar o poder dos formatos interativos como quizzes, enquetes, e desafios que incentivam a participação do público e aumentam as chances de compartilhamento.

Técnicas de SEO para redes sociais são fundamentais para aumentar a descoberta do seu conteúdo. Vamos aprender sobre hashtags estratégicas, palavras-chave, e como otimizar seu perfil e conteúdo para os algoritmos de cada plataforma.",

        "Projeto Prático: Campanha Multiplataforma

Nesta aula final, vamos desenvolver uma campanha de marketing de conteúdo completa que abrange múltiplas plataformas e demonstra como integrar diferentes canais para máxima eficácia. Este projeto prático consolidará todos os conceitos aprendidos e mostrará como executar uma campanha real do início ao fim.

Vamos começar definindo um persona detalhada para nossa campanha, incluindo demographics, interesses, dores, e comportamento online. Essa persona guiará todas as decisões de conteúdo e estratégia da nossa campanha.

Em seguida, vamos criar um calendário de conteúdo de 30 dias que inclui diferentes tipos de conteúdo para cada plataforma: posts educacionais no blog, vídeos curtos no Instagram, threads no Twitter, artigos profissionais no LinkedIn, e vídeos criativos no TikTok.

Para cada conteúdo, vamos definir o objetivo específico (conscientização, engajamento, ou conversão), o formato ideal, a call-to-action, e como ele se conecta com outros conteúdos na campanha.

Vamos criar um sistema de mensuração para acompanhar o desempenho da campanha em cada plataforma, incluindo métricas de alcance, engajamento, cliques, e conversões. Também vamos estabelecer KPIs claros para avaliar o sucesso da campanha.

A parte mais importante será a integração entre plataformas: como usar o conteúdo de blog para nutrir seguidores das redes sociais, como usar as redes sociais para direcionar tráfego para o blog, e como criar uma experiência coesa para o usuário em todos os pontos de contato.

Vamos também planejar estratégias de engajamento comunitário, incluindo como responder a comentários, gerenciar crises, e construir uma comunidade engajada em torno da nossa marca.

Ao final, teremos uma campanha completa e documentada que poderá servir como modelo para suas próprias campanhas futuras, com métricas claras e processos otimizados para máxima eficácia."
      ],
      
      # Design Course - Module 1
      [
        "Introdução ao UI/UX Design

UI/UX Design é uma das áreas mais importantes e em alta no mercado atual. Nesta aula, vamos explorar os fundamentos do design de interfaces e experiência do usuário, entendendo a diferença crucial entre UI e UX e como eles trabalham juntos para criar produtos digitais excepcionais.

UX (User Experience) Design foca na experiência geral do usuário com um produto, incluindo usabilidade, acessibilidade, e satisfação geral. É uma abordagem holística que considera todos os pontos de contato do usuário com o produto, desde o primeiro contato até o uso contínuo.

UI (User Interface) Design foca na aparência visual e interatividade do produto. Isso inclui cores, tipografia, espaçamento, ícones, botões, e todos os elementos visuais que compõem a interface. UI é sobre como o produto se parece e se comporta.

A relação entre UI e UX é fundamental: um excelente UX pode ser arruinado por uma UI ruim, e uma UI bonita não compensa uma UX ruim. O sucesso está em equilibrar ambos para criar produtos que são tanto funcionais quanto agradáveis de usar.

Vamos explorar os princípios fundamentais do design thinking, uma abordagem centrada no humano que envolve empatia, definição, ideação, prototipagem e teste. Essa metodologia nos ajuda a entender profundamente as necessidades dos usuários antes de começar a desenhar soluções.

Também vamos discutir a importância da pesquisa com usuários, incluindo entrevistas, surveys, e testes de usabilidade. Essa pesquisa nos fornece insights valiosos que informam nossas decisões de design e garantimos que estamos criando soluções que realmente resolvem problemas reais.",

        "Conceitos Básicos do Figma

Figma revolucionou o mundo do design digital ao oferecer uma ferramenta colaborativa baseada em nuvem que permite designers trabalhar juntos em tempo real. Nesta aula, vamos explorar a interface do Figma e aprender os conceitos fundamentais para começar a criar designs profissionais.

A interface do Figma é organizada em painéis: o painel esquerdo contém layers e assets, o painel central é sua área de trabalho (canvas), e o painel direito contém propriedades e configurações. Vamos nos familiarizar com cada área e entender como navegar eficientemente.

O conceito de frames no Figma é fundamental: frames são como telas ou páginas do seu design. Vamos aprender a criar frames, configurar suas dimensões para diferentes dispositivos, e organizá-los de forma lógica.

As ferramentas de desenho do Figma incluem formas básicas, canetas, texto, e componentes. Vamos explorar cada ferramenta e aprender atalhos para trabalhar mais eficientemente. A ferramenta de caneta (pen tool) é particularmente poderosa para criar formas customizadas.

O sistema de componentes e estilos do Figma permite criar elementos reutilizáveis que mantêm consistência visual em todo o design. Vamos aprender a criar componentes, definir variantes, e usar estilos para cores, tipografia e efeitos.

O Figma também oferece recursos avançados como prototipagem interativa, que permite criar fluxos de usuário clicáveis, e recursos de colaboração que permitem múltiplos designers trabalharem no mesmo arquivo simultaneamente.

Vamos também explorar os plugins do Figma, que extendem a funcionalidade da ferramenta e automatizam tarefas repetitivas, economizando tempo e melhorando a produtividade."
      ],
      
      # Design Course - Module 2
      [
        "Técnicas Avançadas de Prototipagem

A prototipagem é uma habilidade crucial para designers UX, permitindo testar ideias antes de investir em desenvolvimento. Nesta aula, vamos explorar técnicas avançadas de prototipagem no Figma que criarão experiências interativas realistas e profissionais.

O protótipo interativo do Figma permite criar fluxos de usuário completos com transições, microinterações, e estados diferentes. Vamos aprender a configurar protótipos que simulam a experiência real do usuário, incluindo navegação entre telas, formulários interativos, e animações sutis.

As smart animations do Figma são particularmente poderosas para criar transições naturais. Vamos entender como usar smart animations para criar movimentos que fazem sentido contextualmente e melhoram a experiência do usuário.

Vamos explorar técnicas avançadas como criar protótipos condicionais, onde diferentes ações levam a diferentes resultados, e protótipos com estados variáveis que mudam dinamicamente baseados na interação do usuário.

A prototipagem para dispositivos móveis requer considerações especiais. Vamos aprender a criar protótipos que simulam gestos mobile como swipe, pinch, e tap, e configurar o preview para diferentes dispositivos e tamanhos de tela.

Também vamos discutir como conduzir testes de usabilidade com protótipos, incluindo como preparar cenários de teste, observar comportamentos dos usuários, e coletar feedback valioso para iterar no design.

Vamos aprender a documentar nosso processo de prototipagem e criar especificações detalhadas para desenvolvedores, incluindo medidas, cores, fontes, e comportamentos interativos.",

        "Projeto Prático: Aplicativo Mobile Completo

Nesta aula final, vamos projetar um aplicativo mobile completo do zero, aplicando todos os conceitos de UI/UX e técnicas do Figma que aprendemos. Este projeto prático demonstrará o processo completo de design, desde pesquisa inicial até protótipo final.

Vamos começar com pesquisa de usuários e análise competitiva para entender o mercado e identificar oportunidades. Em seguida, vamos criar personas detalhadas e mapas de jornada do usuário para guiar nossas decisões de design.

Com base na pesquisa, vamos criar wireframes de baixa fidelidade para estruturar a informação e fluxo do aplicativo. Vamos iterar nos wireframes baseados em feedback antes de passar para o design visual.

No design de alta fidelidade, vamos aplicar princípios de design visual incluindo hierarquia visual, contraste, equilíbrio, e ritmo. Vamos criar um sistema de design completo com cores, tipografia, ícones, e componentes reutilizáveis.

Vamos projetar todas as telas principais do aplicativo: onboarding, home, perfil, busca, detalhes, e configurações. Cada tela será cuidadosamente projetada com atenção à usabilidade e estética.

A prototipagem será crucial: vamos criar um protótipo interativo completo que demonstre todos os fluxos principais do aplicativo, incluindo navegação, busca, filtragem, e interações específicas.

Também vamos criar um design system documentado com todas as diretrizes de uso, incluindo grids, espaçamentos, cores, tipografia, e componentes. Isso servirá como guia para desenvolvedores e manterá consistência futura.

Ao final, teremos um portfolio piece completo que demonstra habilidades avançadas de UI/UX design e proficiência no Figma, pronto para apresentar a potenciais empregadores ou clientes."
      ],
      
      # Finance Course - Module 1
      [
        "Introdução ao Mundo dos Investimentos

Investir é uma das habilidades mais importantes para construir riqueza e alcançar independência financeira. Nesta aula, vamos explorar os fundamentos do mundo dos investimentos, entendendo diferentes tipos de investimentos e como começar a construir sua carteira mesmo com pouco dinheiro.

O primeiro passo para investir é entender seu perfil de investidor. Vamos explorar os diferentes perfis - conservador, moderado, e arrojado - e como identificar qual perfil combina com você baseado em sua idade, objetivos, tolerância ao risco, e conhecimento financeiro.

Os investimentos podem ser divididos em renda fixa e renda variável. Renda fixa oferece retornos previsíveis e menor risco, incluindo Tesouro Direto, CDBs, LCIs, e fundos de renda fixa. Renda variável oferece potencial de retornos maiores mas com maior risco, incluindo ações, fundos imobiliários, e fundos de ações.

Vamos entender o conceito crucial de diversificação: não colocar todos os ovos na mesma cesta. Uma carteira bem diversificada reduz o risco geral e pode oferecer retornos mais consistentes ao longo do tempo.

O poder dos juros compostos é talvez o conceito mais importante para entender em investimentos. Vamos ver como pequenos investimentos regulares podem se transformar em valores significativos ao longo do tempo através da mágica dos juros compostos.

Também vamos discutir a importância de ter objetivos claros para seus investimentos - seja aposentadoria, comprar uma casa, ou educação dos filhos - e como alinhar sua estratégia de investimento com esses objetivos.",

        "Conceitos Básicos de Análise de Risco

Todo investimento envolve risco, e entender como analisar e gerenciar esse risco é fundamental para o sucesso a longo prazo. Nesta aula, vamos explorar os conceitos básicos de análise de risco e como tomar decisões informadas sobre seus investimentos.

O risco e retorno são diretamente relacionados: geralmente, maiores retornos potenciais vêm com maiores riscos. Vamos entender essa relação e como encontrar o equilíbrio certo para seu perfil e objetivos.

Existem diferentes tipos de risco que precisamos considerar: risco de mercado, risco de crédito, risco de liquidez, risco inflacionário, e risco cambial. Vamos entender cada tipo e como eles afetam diferentes tipos de investimentos.

A análise fundamental é uma ferramenta importante para avaliar investimentos, especialmente ações. Vamos aprender os conceitos básicos de análise de empresas, incluindo como ler balanços, entender indicadores financeiros, e avaliar a saúde geral de uma empresa.

A análise técnica é outra abordagem que estuda padrões de preços e volumes para prever movimentos futuros. Vamos entender os conceitos básicos de análise técnica, incluindo tendências, suporte e resistência, e indicadores técnicos comuns.

O conceito de alocação de ativos é crucial para gerenciar risco. Vamos aprender como distribuir seus investimentos entre diferentes classes de ativos baseado em seu perfil e objetivos, e como rebalancear sua carteira periodicamente.

Também vamos discutir a importância de ter uma reserva de emergência antes de começar a investir, e como isso se encaixa em sua estratégia financeira geral."
      ],
      
      # Finance Course - Module 2
      [
        "Técnicas Avançadas de Portfolio Management

Construir e gerenciar um portfólio de investimentos eficaz requer mais do que apenas escolher bons ativos. Nesta aula, vamos explorar técnicas avançadas de portfolio management que ajudarão a otimizar seus retornos enquanto gerencia o risco adequadamente.

A teoria moderna do portfólio, desenvolvida por Harry Markowitz, revolucionou o mundo dos investimentos ao demonstrar matematicamente como a diversificação pode reduzir o risco sem necessariamente reduzir retornos. Vamos entender os conceitos fundamentais desta teoria e como aplicá-la na prática.

A fronteira eficiente é um conceito chave que representa o conjunto de portfólios que oferecem o maior retorno esperado para um dado nível de risco. Vamos aprender como construir portfólios que se aproximam desta fronteira ideal.

O rebalanceamento de portfólio é uma técnica crucial para manter sua alocação de ativos alinhada com seus objetivos. Vamos explorar diferentes estratégias de rebalanceamento - periódico, baseado em limiares, ou híbrido - e quando usar cada abordagem.

A estratégia de investimento baseada em índices (passiva) versus gestão ativa é um debate fundamental no mundo dos investimentos. Vamos entender os prós e contras de cada abordagem e como decidir qual funciona melhor para você.

Vamos também explorar técnicas mais avançadas como investimento temático (setorial, geográfico, ou baseado em tendências), investimento em ativos alternativos (imóveis, commodities, criptomoedas), e estratégias de hedge para proteger seu portfólio contra diferentes cenários de mercado.

A análise de correlação entre ativos é crucial para diversificação eficaz. Vamos aprender como analisar correlações e construir portfólios que realmente se beneficiam da diversificação, em vez de apenas ter muitos ativos que se movem juntos.",

        "Projeto Prático: Plano Financeiro Pessoal Completo

Nesta aula final, vamos criar um plano financeiro pessoal completo que integra todos os conceitos que aprendemos. Este projeto prático servirá como um guia abrangente para sua jornada financeira, desde metas de curto prazo até aposentadoria.

Vamos começar com uma análise completa da sua situação financeira atual: renda, despesas, dívidas, economias existentes, e metas financeiras. Essa avaliação honesta é o fundamento para todo o nosso planejamento.

Com base nessa análise, vamos definir metas financeiras SMART (Específicas, Mensuráveis, Atingíveis, Relevantes, Temporais) para diferentes horizontes de tempo: curto prazo (1-2 anos), médio prazo (3-5 anos), e longo prazo (10+ anos).

Vamos criar um orçamento detalhado que não apenas rastreia despesas, mas também otimiza seu fluxo de caixa para maximizar sua capacidade de investir. Vamos identificar áreas onde podemos reduzir despesas sem sacrificar qualidade de vida.

O plano de dívidas é crucial: vamos priorizar o pagamento de dívidas de juros altos enquanto mantemos um plano de investimento consistente. Vamos explorar estratégias como avalanche (maior juros primeiro) versus neve (menor saldo primeiro).

Nosso plano de investimento será personalizado baseado em seu perfil e metas. Vamos definir alocação de ativos específica, escolher produtos de investimento adequados, e estabelecer contribuições regulares automáticas.

Vamos também criar um plano de proteção financeira, incluindo seguro de vida, seguro saúde, e fundo de emergência. Essa proteção é essencial para garantir que imprevistos não destruam seu progresso financeiro.

Finalmente, vamos estabelecer um sistema de monitoramento e revisão periódica para ajustar nosso plano conforme sua situação e o mercado mudam. Um plano financeiro não é estático - ele evolui com você."
      ]
    ]
    
    # Return content based on course, module, and lesson indices
    course_contents = contents[course_index]
    return "Conteúdo da aula não encontrado" unless course_contents
    
    module_contents = course_contents[module_index]
    return "Conteúdo do módulo não encontrado" unless module_contents
    
    lesson_content = module_contents[lesson_index]
    return "Conteúdo da lição não encontrado" unless lesson_content
    
    lesson_content
  end
end
