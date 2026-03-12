# getxarch

Flutter projeleri için **GetX mimarisi** iskelet yapısını otomatik oluşturan CLI aracı.

---

## Kurulum

### Global olarak aktif etmek

```bash
dart pub global activate --source path .
```

> Eğer `dart pub global activate` çalışmıyorsa (native exe çakışması), aşağıdaki **Build** adımını kullanın.

---

## Build & Güncelleme

Kaynak kodda değişiklik yaptıktan sonra aşağıdaki komutu proje klasöründe çalıştırın:

```bash
build.bat
```

Bu komut:
1. `bin/getxarch.exe` dosyasını derler
2. Global exe'yi günceller (`Pub\Cache\bin\getxarch.exe`)
3. `dart run tool/build_bricks.dart` ile Mason brick dosyalarını yeniler

Ya da manuel olarak:

```powershell
dart compile exe bin/getxarch.dart -o bin/getxarch.exe
Copy-Item "$PWD\bin\getxarch.exe" -Destination "C:\Users\yusuf.kurt\AppData\Local\Pub\Cache\bin\getxarch.exe" -Force
```

---

## Kullanım

### `getxarch` — Proje iskeleti oluştur

Flutter projenizin kök klasöründe çalıştırın:

```bash
getxarch
```

Otomatik olarak oluşturulan yapı:

```
lib/
├── main.dart                        # Uygulama giriş noktası (FlutterError + DI + runApp)
└── app/
    ├── app.dart                     # GetMaterialApp (tema, route, geçiş efekti)
    ├── di.dart                      # Global bağımlılık enjeksiyonu
    ├── core/
    │   ├── config/size.dart         # Responsive yardımcılar
    │   ├── constants/               # Renkler, text style'lar, asset sabitleri
    │   ├── helpers/dialog.dart      # Get.dialog yardımcıları
    │   ├── theme/                   # AppTheme + AppThemeData
    │   └── widgets/                 # AppBarWidget, AppTextField, CustomDialog
    ├── data/
    │   ├── enums/                   # Enum barrel
    │   ├── exceptions/              # Exception barrel
    │   ├── extensions/              # Extension barrel
    │   ├── interceptors/            # Interceptor barrel
    │   ├── models/                  # Model barrel
    │   ├── providers/               # Provider barrel
    │   ├── repositories/            # Repository barrel
    │   └── services/local/          # CacheService, LocalError
    ├── modules/
    │   ├── splash/                  # Otomatik login yönlendirmesi
    │   ├── login/                   # Form, validation, loading state
    │   ├── home/                    # Hoş geldiniz kartı + hızlı işlemler grid
    │   ├── dashboard/               # Boş iskelet
    │   └── fatal_error/             # Hata ekranı (argüman ile mesaj alır)
    └── routes/
        ├── app_paths.dart           # Route sabitleri
        └── app_pages.dart           # GetPage tanımları
```

#### Seçenekler

| Seçenek | Kısa | Açıklama |
|---|---|---|
| `--name` | `-n` | Package adını manuel belirt |
| `--output` | `-o` | Hedef klasörü belirt (varsayılan: `.`) |
| `--version` | `-v` | Versiyon bilgisini göster |
| `--help` | `-h` | Yardım göster |

#### Örnekler

```bash
getxarch                           # pubspec.yaml'dan package adını okur
getxarch -n my_app                 # package adını zorla
getxarch -o ./projects/my_app      # farklı klasörde oluştur
getxarch --version                 # versiyon göster
```

---

### `getxarch module <isim>` — Yeni modül ekle

```bash
getxarch module profile
getxarch module order_detail
getxarch module settings
```

Oluşturulan dosyalar (`lib/app/modules/<isim>/`):

```
<isim>/
├── <isim>.dart       # Barrel export
├── bindings.dart     # GetX Bindings (lazyPut controller)
├── controller.dart   # GetxController (isLoading, onInit, refresh)
├── screen.dart       # GetView (RefreshIndicator + loading state)
└── widgets/
    └── widgets.dart  # Widget barrel
```

Otomatik güncellenen dosyalar:

| Dosya | Eklenen |
|---|---|
| `modules/modules.dart` | `export '<isim>/<isim>.dart';` |
| `routes/app_paths.dart` | `static const String <isim> = '/<isim>';` |
| `routes/app_pages.dart` | `GetPage<void>(name: AppPaths.<isim>, ...)` |

---

## Uygulama Akışı

```
main()
  └─ DependencyInjection.init()
  └─ runApp(App())
        └─ GetMaterialApp
              └─ initialRoute: AppPaths.splash
                    ├─ SplashScreen  →  2sn sonra HomeScreen'e yönlendirir
                    ├─ LoginScreen   →  login sonrası HomeScreen'e yönlendirir
                    ├─ HomeScreen    →  Ana sayfa (hoş geldiniz + grid)
                    ├─ DashboardScreen
                    └─ FatalErrorScreen  →  hata mesajı Get.arguments ile gelir
```

---

## Her Modülün Yapısı

```dart
// bindings.dart
class ProfileBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileController>(ProfileController.new);
  }
}

// controller.dart
class ProfileController extends GetxController {
  final isLoading = false.obs;

  @override
  void onInit() { super.onInit(); _load(); }

  Future<void> _load() async { ... }
  Future<void> refresh() => _load();
}

// screen.dart
class ProfileScreen extends GetView<ProfileController> {
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Obx(() => controller.isLoading.value
      ? CircularProgressIndicator()
      : RefreshIndicator(onRefresh: controller.refresh, child: ...)),
  );
}
```

---

## Gereksinimler

- Dart SDK `>=3.0.0`
- Flutter projesi (`pubspec.yaml` mevcut olmalı)
- `get` paketi projeye eklenmiş olmalı

---

*Created by Yusuf — getxarch v0.0.1*

---

## Mason ile Kullanım (GitLab)

Bu repo aynı zamanda iki Mason brick içerir. GitLab'a push ettikten sonra herhangi bir Flutter projesinde kullanabilirsiniz.

### Mason CLI kurulumu

```bash
dart pub global activate mason_cli
```

### Flutter projesinde mason.yaml oluştur

```bash
mason init
```

### Brick'leri GitLab'dan ekle

```bash
# Proje iskeleti brick'i
mason add getxarch_init --git-url https://gitlab.com/<kullanici>/<repo> --git-path bricks/getxarch_init

# Modül brick'i
mason add getxarch_module --git-url https://gitlab.com/<kullanici>/<repo> --git-path bricks/getxarch_module
```

### Kullanım

```bash
# Proje iskeleti oluştur (package_name sorar)
mason make getxarch_init

# Yeni modül ekle (name ve package_name sorar)
mason make getxarch_module
```

> `getxarch_module` brick'i `post_gen` hook sayesinde `modules.dart`, `app_paths.dart` ve `app_pages.dart` dosyalarını otomatik günceller.

### Brick dosyalarını güncelleme

`templates.dart`'ta değişiklik yaptıktan sonra:

```bash
dart run tool/build_bricks.dart
```

Bu script `T.*` metodlarını `{{package_name}}` ve `{{name.pascalCase()}}` gibi Mason değişkenleriyle çağırarak tüm `bricks/*/\_\_brick\_\_/` dosyalarını otomatik üretir. Sonra GitLab'a push etmeniz yeterli.