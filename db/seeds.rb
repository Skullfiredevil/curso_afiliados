# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

require_relative '../lib/lesson_content_generator'

puts "🌱 Starting comprehensive database seeding..."

# Clean existing data
puts "🗑️  Cleaning existing data..."
AffiliateClick.destroy_all
AffiliateSale.destroy_all
Withdrawal.destroy_all
Affiliate.destroy_all
LessonComment.destroy_all
Review.destroy_all
LessonProgress.destroy_all
Lesson.destroy_all
CourseModule.destroy_all
Enrollment.destroy_all
Transaction.destroy_all
Coupon.destroy_all
Course.destroy_all
Category.destroy_all
User.joins(:roles).destroy_all
Role.destroy_all

# Create roles
puts "👥 Creating roles..."
roles_data = [
  { name: 'aluno' },
  { name: 'instrutor' },
  { name: 'afiliado' },
  { name: 'admin' }
]

roles = roles_data.map { |role_data| Role.find_or_create_by!(role_data) }
puts "✅ Created #{Role.count} roles"

# Create users
puts "👤 Creating users..."
users_data = [
  { email: 'admin@demo.com', name: 'Admin Demo', roles: ['admin'] },
  { email: 'joao@demo.com', name: 'João Silva', roles: ['instrutor'] },
  { email: 'maria@demo.com', name: 'Maria Santos', roles: ['instrutor'] },
  { email: 'pedro@demo.com', name: 'Pedro Costa', roles: ['afiliado'] },
  { email: 'ana@demo.com', name: 'Ana Oliveira', roles: ['afiliado'] },
  { email: 'aluno1@demo.com', name: 'Carlos Aluno', roles: ['aluno'] },
  { email: 'aluno2@demo.com', name: 'Juliana Aluna', roles: ['aluno'] },
  { email: 'multi@demo.com', name: 'Multi Role User', roles: ['aluno', 'afiliado', 'instrutor'] }
]

users = []
PASSWORDS = {
  'admin@demo.com'  => 'Admin!2026#Demo',
  'joao@demo.com'   => 'Instrutor!2026#Joao',
  'maria@demo.com'  => 'Instrutor!2026#Maria',
  'pedro@demo.com'  => 'Afiliado!2026#Pedro',
  'ana@demo.com'    => 'Afiliado!2026#Ana',
  'aluno1@demo.com' => 'Aluno!2026#One',
  'aluno2@demo.com' => 'Aluno!2026#Two',
  'multi@demo.com'  => 'Multi!2026#User'
}.freeze

users_data.each do |user_data|
  user = User.find_or_initialize_by(email: user_data[:email])
  user.name = user_data[:name]
  user.balance = 50.00
  pwd = PASSWORDS.fetch(user_data[:email])
  user.password = pwd
  user.password_confirmation = pwd
  user.save!
  user_data[:roles].each do |role_name|
    role = Role.find_by!(name: role_name)
    user.add_role(role_name)
  end
  users << user
  puts "✅ Upserted user: #{user.email} with roles: #{user_data[:roles].join(', ')}"
end

# Create affiliate records for users with afiliado role
puts "💰 Creating affiliate records..."
afiliado_users = users.select { |u| u.has_role?(:afiliado) }
afiliado_users.each do |user|
  affiliate = Affiliate.create!(
    user: user,
    commission_rate: 0.20,
    balance: 300.00,
    code: SecureRandom.hex(8).upcase
  )
  puts "✅ Created affiliate for #{user.name} with code: #{affiliate.code}"
end

# Create categories
puts "📚 Creating categories..."
categories_data = [
  { name: 'Programação', description: 'Cursos de desenvolvimento de software e programação' },
  { name: 'Marketing Digital', description: 'Estratégias de marketing online e redes sociais' },
  { name: 'Design Gráfico', description: 'Design visual, identidade visual e ferramentas de design' },
  { name: 'Finanças Pessoais', description: 'Gestão financeira, investimentos e planejamento' },
  { name: 'Desenvolvimento Pessoal', description: 'Habilidades interpessoais e crescimento profissional' }
]

categories = categories_data.map { |cat_data| Category.create!(cat_data) }
puts "✅ Created #{Category.count} categories"

# Create courses
puts "🎓 Creating courses..."
courses_data = [
  {
    title: 'Ruby on Rails do Zero ao Avançado',
    description: 'Aprenda a desenvolver aplicações web completas com Ruby on Rails, desde os conceitos básicos até técnicas avançadas de deployment e otimização.',
    price: 47.00,
    category: categories[0], # Programação
    instructor: users.find { |u| u.email == 'joao@demo.com' },
    cover_image_url: 'https://picsum.photos/seed/rails-course/800/600.jpg'
  },
  {
    title: 'Marketing de Conteúdo para Redes Sociais',
    description: 'Domine as estratégias de marketing de conteúdo para criar campanhas virais em redes sociais e aumentar seu engajamento.',
    price: 37.00,
    category: categories[1], # Marketing Digital
    instructor: users.find { |u| u.email == 'maria@demo.com' },
    cover_image_url: 'https://picsum.photos/seed/marketing-course/800/600.jpg'
  },
  {
    title: 'Design UI/UX com Figma',
    description: 'Aprenda a criar interfaces incríveis e experiências de usuário memoráveis usando Figma, a ferramenta preferida dos profissionais.',
    price: 27.00,
    category: categories[2], # Design Gráfico
    instructor: users.find { |u| u.email == 'maria@demo.com' },
    cover_image_url: 'https://picsum.photos/seed/design-course/800/600.jpg'
  },
  {
    title: 'Investimentos para Iniciantes',
    description: 'Guia completo para começar a investir com segurança, entendendo o mercado financeiro e construindo sua carteira de investimentos.',
    price: 19.00,
    category: categories[3], # Finanças Pessoais
    instructor: users.find { |u| u.email == 'joao@demo.com' },
    cover_image_url: 'https://picsum.photos/seed/finance-course/800/600.jpg'
  }
]

courses = []
courses_data.each do |course_data|
  course = Course.create!(
    title: course_data[:title],
    description: course_data[:description],
    price: course_data[:price],
    category: course_data[:category],
    instrutor: course_data[:instructor]
  )
  
  # Attach cover image
  require 'open-uri'
  begin
    file = URI.open(course_data[:cover_image_url])
    course.cover_image.attach(io: file, filename: "#{course.slug}-cover.jpg")
  rescue => e
    puts "⚠️  Could not attach cover image for #{course.title}: #{e.message}"
  end
  
  courses << course
  puts "✅ Created course: #{course.title}"
end

# Create course modules and lessons
puts "📖 Creating course modules and lessons..."

# Define unique lesson names for each course
course_lessons = {
  # Ruby on Rails do Zero ao Avançado
  0 => [
    {
      module_title: "Módulo 1: Fundamentos do Ruby",
      lessons: [
        "Aula 1: Introdução ao Ruby e Rails",
        "Aula 2: Configuração do Ambiente de Desenvolvimento",
        "Aula 3: Sintaxe Básica do Ruby",
        "Aula 4: Orientação a Objetos em Ruby"
      ]
    },
    {
      module_title: "Módulo 2: Desenvolvimento Web com Rails",
      lessons: [
        "Aula 5: MVC - Model View Controller",
        "Aula 6: Rotas e Controllers",
        "Aula 7: Models e ActiveRecord",
        "Aula 8: Views e ERB Templates"
      ]
    }
  ],
  # Marketing de Conteúdo para Redes Sociais
  1 => [
    {
      module_title: "Módulo 1: Estratégias de Conteúdo",
      lessons: [
        "Aula 1: O que é Marketing de Conteúdo",
        "Aula 2: Definindo sua Persona",
        "Aula 3: Planejamento de Conteúdo",
        "Aula 4: Calendário Editorial"
      ]
    },
    {
      module_title: "Módulo 2: Redes Sociais",
      lessons: [
        "Aula 5: Instagram Marketing",
        "Aula 6: Facebook para Negócios",
        "Aula 7: LinkedIn Estratégias",
        "Aula 8: TikTok e Reels Virais"
      ]
    }
  ],
  # Design UI/UX com Figma
  2 => [
    {
      module_title: "Módulo 1: Fundamentos de Design",
      lessons: [
        "Aula 1: Introdução ao UI/UX Design",
        "Aula 2: Princípios do Design Visual",
        "Aula 3: Teoria das Cores",
        "Aula 4: Tipografia e Hierarquia"
      ]
    },
    {
      module_title: "Módulo 2: Figma na Prática",
      lessons: [
        "Aula 5: Interface do Figma",
        "Aula 6: Criando Wireframes",
        "Aula 7: Prototipagem Interativa",
        "Aula 8: Design Systems e Componentes"
      ]
    }
  ],
  # Investimentos para Iniciantes
  3 => [
    {
      module_title: "Módulo 1: Conceitos Básicos",
      lessons: [
        "Aula 1: O que são Investimentos",
        "Aula 2: Risco vs Retorno",
        "Aula 3: Tipos de Investimentos",
        "Aula 4: Perfil de Investidor"
      ]
    },
    {
      module_title: "Módulo 2: Investindo na Prática",
      lessons: [
        "Aula 5: Tesouro Direto",
        "Aula 6: Fundos de Investimento",
        "Aula 7: Ações e Bolsa de Valores",
        "Aula 8: Diversificação de Carteira"
      ]
    }
  ]
}

courses.each_with_index do |course, course_index|
  course_lessons[course_index].each_with_index do |module_data, module_index|
    course_module = CourseModule.create!(
      course: course,
      title: module_data[:module_title],
      position: module_index + 1
    )
    
    module_data[:lessons].each_with_index do |lesson_title, lesson_index|
      is_preview = lesson_index < 2 # First 2 lessons are preview
      
      lesson = Lesson.create!(
        course_module: course_module,
        title: lesson_title,
        position: lesson_index + 1,
        is_preview: is_preview
      )
      
      # Create realistic lesson content
      lesson_content = LessonContentGenerator.generate_lesson_content(course_index, module_index, lesson_index)
      
      # Attach lesson content as TXT file
      lesson.attachment.attach(
        io: StringIO.new(lesson_content),
        filename: "#{lesson.title.parameterize}.txt",
        content_type: 'text/plain'
      )
      
      puts "  ✅ Created #{is_preview ? 'preview' : 'paid'} lesson: #{lesson.title}"
    end
    
    puts "✅ Created #{module_data[:module_title]}"
  end
end

# Create enrollments
puts "📝 Creating enrollments..."
enrollment_data = [
  { user: users.find { |u| u.email == 'aluno1@demo.com' }, course: courses[0] },
  { user: users.find { |u| u.email == 'aluno2@demo.com' }, course: courses[1] },
  { user: users.find { |u| u.email == 'multi@demo.com' }, course: courses[2] }
]

enrollments = []
enrollment_data.each do |enroll_data|
  enrollment = Enrollment.create!(
    user: enroll_data[:user],
    course: enroll_data[:course]
  )
  
  # Create transaction for enrollment
  Transaction.create!(
    user: enroll_data[:user],
    course: enroll_data[:course],
    enrollment_id: enrollment.id,
    amount: enroll_data[:course].price,
    transaction_type: 'purchase',
    status: 'completed'
  )
  
  enrollments << enrollment
  puts "✅ Created enrollment: #{enroll_data[:user].name} → #{enroll_data[:course].title}"
end

# Create reviews
puts "⭐ Creating reviews..."
reviews_data = [
  { user: users.find { |u| u.email == 'aluno1@demo.com' }, course: courses[0], rating: 5, comment: 'Excelente curso! O instructor explica muito bem e o conteúdo é completo.' },
  { user: users.find { |u| u.email == 'aluno2@demo.com' }, course: courses[1], rating: 4, comment: 'Muito bom, mas poderia ter mais exemplos práticos.' },
  { user: users.find { |u| u.email == 'multi@demo.com' }, course: courses[2], rating: 5, comment: 'Contenido incrível! Super recomendo.' },
  { user: users.find { |u| u.email == 'aluno1@demo.com' }, course: courses[3], rating: 3, comment: 'Básico demais para quem já tem algum conhecimento.' },
  { user: users.find { |u| u.email == 'aluno2@demo.com' }, course: courses[0], rating: 4, comment: 'Ótimo para iniciantes, mas falta conteúdo avançado.' },
  { user: users.find { |u| u.email == 'multi@demo.com' }, course: courses[1], rating: 5, comment: 'Aprendi muito sobre marketing digital!' },
  { user: users.find { |u| u.email == 'aluno1@demo.com' }, course: courses[2], rating: 4, comment: 'O curso é bom, mas poderia ter mais projetos.' },
  { user: users.find { |u| u.email == 'aluno2@demo.com' }, course: courses[3], rating: 5, comment: 'Perfeito para quem está começando a investir!' },
  { user: users.find { |u| u.email == 'multi@demo.com' }, course: courses[0], rating: 5, comment: 'O melhor curso de Rails que já fiz!' },
  { user: users.find { |u| u.email == 'aluno1@demo.com' }, course: courses[1], rating: 3, comment: 'Conteúdo bom, mas a qualidade do vídeo poderia melhorar.' },
  { user: users.find { |u| u.email == 'aluno2@demo.com' }, course: courses[2], rating: 4, comment: 'Gostei muito, aprendi a usar o Figma com facilidade.' },
  { user: users.find { |u| u.email == 'multi@demo.com' }, course: courses[3], rating: 4, comment: 'Bom conteúdo, mas gostaria de mais estratégias avançadas.' },
  { user: users.find { |u| u.email == 'aluno1@demo.com' }, course: courses[2], rating: 5, comment: 'Incrível! O instructor é muito didático.' },
  { user: users.find { |u| u.email == 'aluno2@demo.com' }, course: courses[0], rating: 4, comment: 'Curso completo e bem estruturado.' },
  { user: users.find { |u| u.email == 'multi@demo.com' }, course: courses[1], rating: 5, comment: 'Conteúdo atual e relevante para o mercado.' }
]

reviews_data.each do |review_data|
  review = Review.create!(
    user: review_data[:user],
    course: review_data[:course],
    rating: review_data[:rating],
    comment: review_data[:comment]
  )
  puts "✅ Created review: #{review_data[:rating]} stars for #{review_data[:course].title}"
end

# Create affiliate sales and clicks
puts "💸 Creating affiliate sales and clicks..."
affiliate_users = users.select { |u| u.has_role?(:afiliado) }
affiliate_sales_data = [
  { affiliate: affiliate_users[0].affiliate, course: courses[0], enrollment: enrollments[0] },
  { affiliate: affiliate_users[1].affiliate, course: courses[1], enrollment: enrollments[1] }
]

affiliate_sales_data.each do |sale_data|
  commission = sale_data[:course].price * 0.20
  
  # Create affiliate click
  AffiliateClick.create!(
    affiliate: sale_data[:affiliate],
    course: sale_data[:course],
    ip_address: '192.168.1.1',
    user_agent: 'Mozilla/5.0 (Demo Browser)'
  )
  
  # Create affiliate sale
  sale = AffiliateSale.create!(
    affiliate: sale_data[:affiliate],
    course: sale_data[:course],
    enrollment: sale_data[:enrollment],
    commission: commission
  )
  
  # Update affiliate balance
  sale_data[:affiliate].update!(balance: sale_data[:affiliate].balance + commission)
  
  puts "✅ Created affiliate sale: R$ #{commission.round(2)} commission for #{sale_data[:affiliate].user.name}"
end

# Create pending withdrawals (one-time, outside sales loop)
puts "🏧 Creating pending withdrawals..."
withdrawals_data = [
  { affiliate: affiliate_users[0].affiliate, amount: 15.50, notes: "Pagamento de comissão do curso Rails" },
  { affiliate: affiliate_users[1].affiliate, amount: 25.00, notes: "Comissão de marketing digital" },
  { affiliate: affiliate_users[0].affiliate, amount: 40.00, notes: "Bônus mensal de afiliado" },
  { affiliate: affiliate_users[1].affiliate, amount: 32.75, notes: "Campanha especial" },
  { affiliate: affiliate_users[0].affiliate, amount: 18.25, notes: "Comissão recorrente" },
  { affiliate: affiliate_users[0].affiliate, amount: 55.00, notes: "Saque trimestral" },
  { affiliate: affiliate_users[1].affiliate, amount: 48.90, notes: "Bônus de performance" },
  { affiliate: affiliate_users[0].affiliate, amount: 27.40, notes: "Campanha de verão" },
  { affiliate: affiliate_users[1].affiliate, amount: 19.80, notes: "Comissão extra" },
  { affiliate: affiliate_users[0].affiliate, amount: 22.10, notes: "Pagamento recorrente" }
].compact

withdrawals_data.each do |withdrawal_data|
  next unless withdrawal_data[:affiliate]

  withdrawal = Withdrawal.create!(
    affiliate: withdrawal_data[:affiliate],
    amount: withdrawal_data[:amount],
    status: 'pending',
    notes: withdrawal_data[:notes]
  )
  puts "✅ Created pending withdrawal: R$ #{withdrawal_data[:amount]} for #{withdrawal_data[:affiliate].user.name}"
end

# Create coupons
puts "🎫 Creating coupons..."
coupons_data = [
  { code: 'WELCOME10', discount_type: 'percentage', discount_value: 10, minimum_amount: 10, usage_limit: 50, expires_at: 3.months.from_now },
  { code: 'PROMO20', discount_type: 'fixed', discount_value: 20, minimum_amount: 10, usage_limit: 30, expires_at: 2.months.from_now },
  { code: 'VERAO25', discount_type: 'percentage', discount_value: 25, minimum_amount: 10, usage_limit: 25, expires_at: 1.month.from_now }
]

coupons_data.each do |coupon_data|
  coupon = Coupon.create!(coupon_data)
  puts "✅ Created coupon: #{coupon.code}"
end

puts "\n🎉 Database seeding completed successfully!"
puts "\n📊 Summary:"
puts "  • Users: #{User.count}"
puts "  • Roles: #{Role.count}"
puts "  • Categories: #{Category.count}"
puts "  • Courses: #{Course.count}"
puts "  • Modules: #{CourseModule.count}"
puts "  • Lessons: #{Lesson.count}"
puts "  • Enrollments: #{Enrollment.count}"
puts "  • Reviews: #{Review.count}"
puts "  • Affiliates: #{Affiliate.count}"
puts "  • Affiliate Sales: #{AffiliateSale.count}"
puts "  • Withdrawals: #{Withdrawal.count}"
puts "  • Coupons: #{Coupon.count}"
puts "\n🔐 Demo passwords:"
PASSWORDS.each do |email, pwd|
  puts "  • #{email.ljust(22)} → #{pwd}"
end
