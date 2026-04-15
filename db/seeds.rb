# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Create a default user for testing
user = User.find_or_create_by!(email: "test@example.com") do |u|
  u.password = "password"
  u.password_confirmation = "password"
end

# Prefer an existing real account so seeded data is visible after normal login
target_user = User.where.not(id: user.id).order(:created_at).first || user

# Clear prior seeded projects for the target and demo accounts
[user, target_user].uniq.each do |account|
  account.projects.destroy_all
end

# Create 15 sample projects
projects_data = [
  # 7 New Projects (%0)
  { title: "E-Ticaret Web Sitesi", description: "Modern bir e-ticaret platformu geliştirme projesi. Kullanıcı dostu arayüz ve güvenli ödeme sistemi.", deadline: nil },
  { title: "Mobil Uygulama Geliştirme", description: "iOS ve Android için fitness takip uygulaması. Adım sayacı, kalori hesaplama ve antrenman planları.", deadline: nil },
  { title: "Kurumsal Blog Sitesi", description: "Şirket için SEO dostu blog platformu. İçerik yönetimi sistemi ve sosyal medya entegrasyonu.", deadline: nil },
  { title: "Veri Analizi Dashboard", description: "Şirket verilerini görselleştiren interaktif dashboard. Grafikler, raporlar ve gerçek zamanlı güncellemeler.", deadline: nil },
  { title: "AI Chatbot Sistemi", description: "Müşteri hizmetleri için yapay zeka destekli chatbot. Doğal dil işleme ve öğrenme algoritmaları.", deadline: nil },
  { title: "API Geliştirme", description: "Üçüncü parti entegrasyonlar için RESTful API. Güvenlik, dokümantasyon ve performans optimizasyonu.", deadline: nil },
  { title: "Eğitim Platformu", description: "Online eğitim sitesi. Video dersler, quizler ve ilerleme takibi.", deadline: nil },

  # 4 Ongoing Projects
  { title: "Sağlık Takip Uygulaması", description: "Hastaların sağlık verilerini takip eden mobil uygulama. Doktor randevuları ve ilaç hatırlatıcıları.", deadline: Date.today + 30 },
  { title: "Finans Yönetim Sistemi", description: "Kişisel finans yönetimi uygulaması. Bütçe planlama, harcama analizi ve yatırım takibi.", deadline: Date.today + 45 },
  { title: "Sosyal Medya Yönetim Aracı", description: "Çoklu platform sosyal medya yönetimi. Gönderi planlama, analitik ve etkileşim takibi.", deadline: Date.today + 60 },
  { title: "E-Öğrenme Portalı", description: "Kurumsal eğitim platformu. Sertifika sistemi ve ilerleme raporları.", deadline: Date.today + 90 },

  # 4 Completed Projects
  { title: "Portföy Web Sitesi", description: "Yaratıcı portfolyo sitesi. Galeri, iletişim formu ve proje gösterimi.", deadline: Date.today - 10 },
  { title: "Görev Yönetim Uygulaması", description: "Takım işbirliği için görev yönetim sistemi. Atama, takip ve raporlama.", deadline: Date.today - 20 },
  { title: "Restoran Rezervasyon Sistemi", description: "Online rezervasyon platformu. Masa yönetimi ve müşteri geri bildirimleri.", deadline: Date.today - 30 },
  { title: "Haber Sitesi", description: "Güncel haberler sitesi. Kategori bazlı haberler ve arama sistemi.", deadline: Date.today - 40 }
]

projects_data.each do |data|
  project = target_user.projects.create!(data)

  # Add tasks based on project type
  case project.title
  when "E-Ticaret Web Sitesi", "Mobil Uygulama Geliştirme", "Kurumsal Blog Sitesi", "Veri Analizi Dashboard", "AI Chatbot Sistemi", "API Geliştirme", "Eğitim Platformu"
    # New projects - no tasks or incomplete
    # Leave empty for %0
  when "Sağlık Takip Uygulaması"
    project.tasks.create!(content: "Kullanıcı arayüzü tasarımı", completed: true)
    project.tasks.create!(content: "Veritabanı şeması oluşturma", completed: true)
    project.tasks.create!(content: "API entegrasyonu", completed: false)
    project.tasks.create!(content: "Test ve hata düzeltme", completed: false)
  when "Finans Yönetim Sistemi"
    project.tasks.create!(content: "Gereksinim analizi", completed: true)
    project.tasks.create!(content: "Prototip geliştirme", completed: true)
    project.tasks.create!(content: "Backend geliştirme", completed: true)
    project.tasks.create!(content: "Frontend geliştirme", completed: false)
    project.tasks.create!(content: "Güvenlik testleri", completed: false)
  when "Sosyal Medya Yönetim Aracı"
    project.tasks.create!(content: "Platform araştırması", completed: true)
    project.tasks.create!(content: "UI/UX tasarımı", completed: true)
    project.tasks.create!(content: "API bağlantıları", completed: true)
    project.tasks.create!(content: "Gönderi planlama özelliği", completed: true)
    project.tasks.create!(content: "Analitik dashboard", completed: false)
  when "E-Öğrenme Portalı"
    project.tasks.create!(content: "İçerik yapısı planlama", completed: true)
    project.tasks.create!(content: "Video upload sistemi", completed: true)
    project.tasks.create!(content: "Quiz sistemi geliştirme", completed: true)
    project.tasks.create!(content: "Sertifika sistemi", completed: false)
    project.tasks.create!(content: "Mobil uyumluluk", completed: false)
  when "Portföy Web Sitesi"
    project.tasks.create!(content: "Tasarım konsepti", completed: true)
    project.tasks.create!(content: "HTML/CSS geliştirme", completed: true)
    project.tasks.create!(content: "JavaScript animasyonları", completed: true)
    project.tasks.create!(content: "İletişim formu", completed: true)
    project.tasks.create!(content: "SEO optimizasyonu", completed: true)
  when "Görev Yönetim Uygulaması"
    project.tasks.create!(content: "Veritabanı tasarımı", completed: true)
    project.tasks.create!(content: "Kullanıcı yönetimi", completed: true)
    project.tasks.create!(content: "Görev CRUD işlemleri", completed: true)
    project.tasks.create!(content: "Takım işbirliği özellikleri", completed: true)
    project.tasks.create!(content: "Bildirim sistemi", completed: true)
  when "Restoran Rezervasyon Sistemi"
    project.tasks.create!(content: "Rezervasyon algoritması", completed: true)
    project.tasks.create!(content: "Masa yönetimi", completed: true)
    project.tasks.create!(content: "Ödeme entegrasyonu", completed: true)
    project.tasks.create!(content: "Müşteri yorumları", completed: true)
    project.tasks.create!(content: "Admin paneli", completed: true)
  when "Haber Sitesi"
    project.tasks.create!(content: "Haber kategorileri", completed: true)
    project.tasks.create!(content: "Haber editörü", completed: true)
    project.tasks.create!(content: "Arama sistemi", completed: true)
    project.tasks.create!(content: "RSS feed", completed: true)
    project.tasks.create!(content: "Yorum sistemi", completed: true)
  end
end

puts "Created #{target_user.projects.count} projects with sample data for #{target_user.email}."
