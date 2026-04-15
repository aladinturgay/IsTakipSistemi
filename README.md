# IsTakipSistemi

IsTakipSistemi, Rails ile geliştirilmiş bir proje ve görev takip uygulamasıdır. Kullanıcılar giriş yapabilir, kendi projelerini oluşturabilir, görev ekleyebilir, görevlerin tamamlanma durumunu yönetebilir ve projeleri kanban yapısında takip edebilir.

## Ozellikler

- Devise ile kullanıcı kayıt ve giriş sistemi
- Proje oluşturma, düzenleme, silme ve listeleme
- Proje detay ekranında görev ekleme ve silme
- Görev tamamlandı durumu değiştirme
- Kanban görünümü: yeni, devam eden ve tamamlanan projeler
- Dashboard ekranında özet kartlar ve proje durum dağılımı grafiği
- Örnek veri üretimi için seed desteği

## Kullanilan Teknolojiler

- Ruby on Rails 8
- PostgreSQL
- Devise
- Turbo ve Stimulus
- Importmap
- Chart.js

## Kurulum

### Gereksinimler

- Ruby
- Bundler
- PostgreSQL

### Adimlar

```bash
git clone <repo-url>
cd IsTakipSistemi
cp .env.example .env
bundle install
bin/rails db:create
bin/rails db:migrate
bin/rails db:seed
bin/rails server
```

Uygulama varsayılan olarak şu adreste açılır:

```text
http://localhost:3000
```

## Veritabani Yapilandirmasi

Veritabanı ayarları [config/database.yml](config/database.yml) içinde yer alır. Uygulama veritabanı bağlantısını ortam değişkenlerinden okur.

Ornek `.env` değişkenleri:

```env
DB_USERNAME=postgres
DB_PASSWORD=
DB_HOST=localhost
```

Public bir GitHub reposuna göndermeden önce veritabanı kullanıcı adı ve şifre gibi yerel bilgileri doğrudan dosyaya yazmamak gerekir.

## Ornek Kullanici

Seed sonrası uygulamada örnek projeler atanmış bir kullanıcı oluşur ya da mevcut ilk kullanıcıya veriler bağlanır.

Varsayılan demo hesabı:

- E-posta: test@example.com
- Şifre: password

Not: Eğer sistemde daha önce oluşturulmuş gerçek bir kullanıcı varsa, örnek projeler o kullanıcı hesabına bağlanır.

## Ornek Veriler

Seed komutu aşağıdaki demoları oluşturur:

- 15 örnek proje
- 39 örnek görev
- Farklı ilerleme yüzdelerine sahip proje dağılımı

Tekrar yüklemek için:

```bash
bin/rails db:seed
```

## Test

Testleri çalıştırmak için:

```bash
bin/rails test
```

## Proje Yapisi

- [app/controllers](app/controllers): Controller dosyaları
- [app/models](app/models): Model dosyaları
- [app/views](app/views): ERB view dosyaları
- [db/seeds.rb](db/seeds.rb): Örnek veri üretimi
- [config/routes.rb](config/routes.rb): Uygulama rotaları

## Gelistirme Notlari

- Görev durumu değiştiğinde proje tamamlanma yüzdesi otomatik güncellenir.
- Dashboard ekranındaki grafik ve sayaçlar dinamik verilerden beslenir.
- Her kullanıcı yalnızca kendi proje ve görevlerini görür.
