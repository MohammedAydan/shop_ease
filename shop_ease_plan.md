# مشروع ShopEase — توزيع المهام

تطبيق متجر بسيط: منتجات من API، بحث وفئات، تفاصيل منتج، سلة ومفضلة.

الفكرة ببساطة:

- **عضو 1 (محمد أيدن)** بيجهز الأساس الأول (الـ Models والـ Services والثيم)، وبعدين الـ Splash بالأنيميشن وشاشة الترحيب (Welcome).
- **عضو 2 (محمد جمال)** مسؤول عن الـ Navigation وعن (Explore).
- **الأعضاء 3 و 4 و 5** بيبنوا شاشاتهم بالكامل، وبيستخدموا الخدمات الجاهزة.
- **مفيش Widgets مشتركة.** كل Widget بتاعة شاشة واحدة، وصاحبها بس اللي بيستخدمها.

---

## 1. مين بيعمل إيه

| العضو | الدور | الشاشة | الملفات |
| --- | --- | --- | --- |
| عضو 1 (محمد أيدن) | الأساس + الـ API + Splash + Welcome | Splash + Welcome | `main.dart`، `app_theme.dart`، `app_routes.dart`، الـ Models، الـ Services، `splash_screen.dart`، `welcome_screen.dart` |
| عضو 2 (محمد جمال) | الـ Navigation | Explore | `main_nav_screen.dart`، `explore_screen.dart`، `category_chip.dart` |
| عضو 3 | الرئيسية | Home | `home_screen.dart`، `product_card.dart` |
| عضو 4 | شاشة التفاصيل | Details | `details_screen.dart`، `quantity_selector.dart` |
| عضو 5 | السلة والمفضلة | Cart & Favorites | `cart_favorites_screen.dart` |

---

## 2. متطلبات المشروع ومين بيغطيها

| المتطلب | مين بيغطيه |
| --- | --- |
| 4 شاشات على الأقل | Splash (1) · Welcome (1) · Home (3) · Explore (2) · Details (4) · Cart & Favorites (5) |
| Scaffold + AppBar | الكل |
| Card + Stack + Row + Column + Container + Padding | Card و Stack في ProductCard (3) · Row و Column في Details (4) · Container و Padding في الكل |
| ListView و GridView | Grid في Home (3) · List في Explore (2) · List في السلة والمفضلة (5) |
| StatefulWidget + setState | الكل |
| Form + Validation | Explore (2) |
| زرار بيغير حاجة على الشاشة | المفضلة والكمية في Details (4) · زرار +/- في السلة (5) |
| Named Routes + تمرير بيانات | Routes (1) · الـ arguments من Home (3) و Explore (2) و Cart (5) |
| BottomNavigationBar | MainNav (2) |
| AlertDialog / SnackBar / BottomSheet | Details (4) · Cart (5) |
| http + fromJson | Services والـ Product (1) |
| FutureBuilder + Loading + Error + Retry | Home (3) · Explore (2) |
| Implicit Animations (2 على الأقل) | AnimatedContainer في CategoryChip (2) · AnimatedContainer و AnimatedOpacity في Details (4) |
| Hero بين الـ list والـ details | Home (3) · Explore (2) · Details (4) |
| Bonus: AnimationController | Splash (1) |
| الملفات مقسمة في فولدرات | الهيكل من عضو 1 (محمد أيدن) |

---

## 3. الهيكل والملفات

```text
lib/
├── main.dart                          ← عضو 1 (محمد أيدن)
├── theme/
│   └── app_theme.dart                 ← عضو 1 (محمد أيدن)
├── models/
│   ├── product.dart                   ← عضو 1 (محمد أيدن)
│   └── cart_item.dart                 ← عضو 1 (محمد أيدن)
├── services/
│   ├── product_api_service.dart       ← عضو 1 (محمد أيدن)
│   ├── explore_api_service.dart       ← عضو 1 (محمد أيدن)
│   └── cart_service.dart              ← عضو 1 (محمد أيدن)
├── routes/
│   └── app_routes.dart                ← عضو 1 (محمد أيدن)
├── screens/
│   ├── splash_screen.dart             ← عضو 1 (محمد أيدن)
│   ├── welcome_screen.dart            ← عضو 1 (محمد أيدن)
│   ├── main_nav_screen.dart           ← عضو 2 (محمد جمال)
│   ├── explore_screen.dart            ← عضو 2 (محمد جمال)
│   ├── home_screen.dart               ← عضو 3
│   ├── details_screen.dart            ← عضو 4
│   └── cart_favorites_screen.dart     ← عضو 5
└── widgets/                           (كل Widget بتاعة شاشة واحدة بس)
    ├── category_chip.dart             ← عضو 2 (محمد جمال)
    ├── product_card.dart              ← عضو 3
    └── quantity_selector.dart         ← عضو 4
```

الـ `http` بيتستخدم في `services/` بس. الشاشات والـ Widgets ممنوع تستوردها.

### 3.1 وظيفة كل ملف وحدود كل عضو (عشان محدش يشتغل شغل غيره)

#### عضو 1 (محمد أيدن) — الأساس + الـ API + Splash + Welcome

- **`pubspec.yaml` و `AndroidManifest.xml`:** إضافة مكتبة `http` وإذن الإنترنت (`INTERNET`).
- **`lib/main.dart`:** نقطة بداية التطبيق؛ بيربط `MaterialApp` بالثيم (`AppTheme.light`) والمسارات (`AppRoutes.routes`) ويبدأ من `'/'`.
- **`lib/theme/app_theme.dart`:** ألوان التطبيق والثيم الموحّد (`Primary`، `Accent`، `Background`، وشكل الكروت).
- **`lib/routes/app_routes.dart`:** خريطة الـ Named Routes الأربعة (`'/'` ← `SplashScreen`، `'/welcome'` ← `WelcomeScreen`، `'/main'` ← `MainNavScreen`، `'/details'` ← `DetailsScreen`).
- **`lib/models/product.dart`:** كلاس `Product` ودالة `fromJson` لتحويل بيانات الـ API.
- **`lib/models/cart_item.dart`:** كلاس `CartItem` اللي بيربط المنتج بالكمية (`quantity`).
- **`lib/services/product_api_service.dart`:** الاتصال بالـ API لجلب كل المنتجات (`getAllProducts`) ورمي `Exception` عند الفشل.
- **`lib/services/explore_api_service.dart`:** الاتصال بالـ API للبحث والفئات ومنتجات الفئة (`searchProducts`، `getCategories`، `getProductsByCategory`).
- **`lib/services/cart_service.dart`:** قوائم السلة والمفضلة وكل عملياتها (`isFavorite`، `toggleFavorite`، `addToCart`، `removeFromCart`، `updateQuantity`، `getTotalPrice`، `clearCart`).
- **`lib/screens/splash_screen.dart`:** شاشة البداية بأنيميشن `AnimationController` (`ScaleTransition` + `FadeTransition`) والانتقال لـ `'/welcome'` عبر `Timer` مع `dispose`.
- **`lib/screens/welcome_screen.dart`:** شاشة ترحيبية بتظهر بعد الـ `SplashScreen`؛ بتعرّف المستخدم بالتطبيق وفيها زرار ينقله لـ `'/main'` بـ `Navigator.pushReplacementNamed`.
- **حدوده:** بيجهّز البيانات والخدمات والثيم والـ Routes والبداية والترحيب بس، ومالوش علاقة ببناء واجهات باقي الشاشات.

#### عضو 2 (محمد جمال) — الـ Navigation + Explore

- **`lib/screens/main_nav_screen.dart`:** الشاشة الحاوية للـ `BottomNavigationBar` بـ 3 تابات (`Home`، `Explore`، `Cart & Favorites`) وبتبدّل بينهم بـ `setState` بدون `IndexedStack`.
- **`lib/screens/explore_screen.dart`:** شاشة البحث والفئات؛ فيها `Form` بحث بـ `Validation`، وصف الفئات الأفقي، وقائمة النتائج بـ `FutureBuilder` (Loading / Error + Retry / لا توجد نتائج)، مع `Hero` على صورة المنتج والانتقال لـ `'/details'`.
- **`lib/widgets/category_chip.dart`:** ودجت زرار فئة واحد بـ `AnimatedContainer` يغيّر لونه وإطاره حسب `selected` (لشاشة `Explore` بس).
- **حدوده:** ممنوع يستورد `http` أو يكتب كود API (ينادي `ExploreApiService` الجاهز)، وممنوع يبني محتوى `Home` أو `Details` أو `Cart`، وممنوع يعمل Error Widget مشتركة.

#### عضو 3 — الرئيسية (Home) + الـ QA

- **`lib/screens/home_screen.dart`:** الشاشة الرئيسية (التاب الأول)؛ بتجيب المنتجات عبر `ProductApiService.getAllProducts()` جوه `FutureBuilder` (Loading / Error + Retry / `GridView` عمودين)، والضغط على أي منتج ينقل لـ `'/details'` مع تمرير `Product`.
- **`lib/widgets/product_card.dart`:** ودجت كارت المنتج لشاشة `Home` بس؛ `Card` فيه `Stack` (صورة المنتج جوه `Hero(tag: 'product-${product.id}')` وفوقها شارة التقييم) مع الاسم والسعر بـ `TextOverflow.ellipsis`.
- **الـ QA (بعد انتهاء الكل):** يجرّب كل سيناريوهات التطبيق بعد الدمج، وأي مشكلة يبلغ صاحب الملف بيها في الجروب.
- **حدوده:** ممنوع يستورد `http` أو يعدّل `ProductApiService`، وممنوع يحط `BottomNavigationBar` في شاشته (موجود في `MainNavScreen`)، وفي الـ QA **ممنوع يعدّل ملف غيره** بنفسه.

#### عضو 4 — شاشة التفاصيل (Details)

- **`lib/screens/details_screen.dart`:** شاشة تفاصيل المنتج؛ بتستقبل `Product` من `arguments` وتعرضه داخل `SingleChildScrollView` مع `Hero(tag: 'product-${product.id}')`، وزرار المفضلة بـ `AnimatedContainer`، وزرار `Add to Cart` مع حساب السعر الإجمالي و`SnackBar` ونص تأكيد بـ `AnimatedOpacity`، وزرار `Shipping & Warranty` لفتح `showModalBottomSheet`.
- **`lib/widgets/quantity_selector.dart`:** ودجت عدّاد الكمية (`-` / الرقم / `+`) من `1` لحد `maxQuantity` وتبعت القيمة الجديدة بـ `onChanged` (لشاشة `Details` بس).
- **حدوده:** ممنوع يكتب منطق السلة أو المفضلة (ينادي `CartService` الجاهز)، وممنوع يعمل أي طلب API لأن المنتج بيوصله جاهز في `arguments`، وممنوع يحط `BottomNavigationBar` في الشاشة.

#### عضو 5 — السلة والمفضلة (Cart & Favorites)

- **`lib/screens/cart_favorites_screen.dart`:** شاشة واحدة بـ `DefaultTabController` و`TabBar` بتابين:
  - **تاب Cart:** `ListView.builder` على `CartService.cartItems`، أزرار `+`/`-` لتحديث الكمية (`updateQuantity`)، حذف بـ `AlertDialog` (`removeFromCart`)، عرض الإجمالي (`getTotalPrice`)، وزرار `Checkout` بـ `AlertDialog` ثم `clearCart()` و`SnackBar`.
  - **تاب Favorites:** `ListView.builder` على `CartService.favorites`، زرار قلب للحذف (`toggleFavorite`)، والضغط على منتج يفتح `'/details'` بـ `await` وتحديث الشاشة بـ `setState` عند الرجوع، وعرض رسالة بسيطة لو أي قايمة فاضية.
- **حدوده:** ممنوع يكتب منطق حسابات أو قوائم جديدة (يستخدم `CartService` الجاهز بس)، **ممنوع يحط `Hero` في الشاشة دي نهائياً**، وممنوع يستخدم `quantity_selector.dart` بتاع عضو 4 أو يحط `BottomNavigationBar`.

---

## 4. العقد المشترك

الكل بيستخدم الأسماء دي بالظبط. أي تغيير فيها لازم الجروب كله يوافق عليه.

### 4.1 الـ Routes

| الاسم | الشاشة | ملاحظة |
| --- | --- | --- |
| `'/'` | `SplashScreen` | أول شاشة |
| `'/welcome'` | `WelcomeScreen` | شاشة ترحيبية بعد الـ Splash |
| `'/main'` | `MainNavScreen` | فيها الـ BottomNavigationBar |
| `'/details'` | `DetailsScreen` | بتستقبل `Product` في `arguments` |

الـ `app_routes.dart` فيه الـ Map دي. الـ Splash بينتقل لـ `/welcome`، و `Welcome` بينتقل لـ `/main`، ومفيش شاشة تانية بتنتقل لـ `/` أو `/welcome` أو `/main` غيرهم.

### 4.2 الـ Hero

- الـ tag دايماً: `'product-${product.id}'`
- بيتحط في **Home** و **Explore** و **Details** بس.
- **ممنوع** في تاب السلة والمفضلة.

### 4.3 الـ Models (عضو 1 (محمد أيدن))

```dart
// models/product.dart
class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final double rating;
  final String category;
  final String thumbnail;
  final int stock;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.rating,
    required this.category,
    required this.thumbnail,
    required this.stock,
  });

  factory Product.fromJson(Map<String, dynamic> json);
}

// models/cart_item.dart
class CartItem {
  final Product product;
  int quantity;
  CartItem({required this.product, required this.quantity});
}
```

### 4.4 الـ Services (عضو 1 (محمد أيدن))

```dart
// services/product_api_service.dart
class ProductApiService {
  static Future<List<Product>> getAllProducts();
}

// services/explore_api_service.dart
class ExploreApiService {
  static Future<List<Product>> searchProducts(String query);
  static Future<List<String>> getCategories();
  static Future<List<Product>> getProductsByCategory(String category);
}

// services/cart_service.dart
class CartService {
  static final List<Product> favorites;
  static final List<CartItem> cartItems;

  static bool isFavorite(Product product);
  static void toggleFavorite(Product product);
  static void addToCart(Product product, {int quantity = 1});
  static void removeFromCart(Product product);
  static void updateQuantity(Product product, int quantity);
  static double getTotalPrice();
  static void clearCart();
}
```

**قواعد الـ Services:**

- الـ Services بتتنادى مباشرة بالـ Class name، مفيش `new`.
- الـ Services بترمي `Exception` لو الـ status مش 200. الشاشة هي اللي بتعرض الرسالة.
- استخدم `Uri.https` مش string عشان الكلام العربي والمسافات يتعملوا encode صح.
- الـ API بيرجع `{"products": [...]}` في الروابط الأولانية، وقائمة الفئات بترجع List من النصوص.

### 4.5 نمط الـ Error (مش Widget مشتركة)

كل شاشة بتكتب الـ Error بتاعها داخل الـ `FutureBuilder` جوه الملف بتاعها:

- في حالة التحميل (`ConnectionState.waiting`): عرض `CircularProgressIndicator`.
- في حالة الخطأ (`hasError`): عرض أيقونة + رسالة خطأ + زرار `Retry`.
- الـ `_retry` بيعمل `setState` ويعيد استدعاء الـ Service.
- الـ Future لازم يتخزن في متغير جوه الـ State (`_future`)، مش يتنادى جوه الـ `build`.

### 4.6 الألوان (`theme/app_theme.dart` — عضو 1 (محمد أيدن))

- الأساسي: `Color(0xFF3F51B5)`
- المساعد: `Color(0xFFFF9800)`
- الخلفية: `Color(0xFFF5F6FA)`
- الكروت: أبيض، و `borderRadius` = 12

---

## 5. ترتيب الشغل

| المرحلة | عضو 1 (محمد أيدن) | عضو 2 (محمد جمال) | الأعضاء 3 و 4 و 5 |
| --- | --- | --- | --- |
| المرحلة 1 | يرفع الهيكل كله (ملفات بالأسماء بالظبط + Models + Routes + Theme) وبيكتب في الجروب "الهيكل جاهز" | يقرأ العقد ويكتب Explore في ملف مؤقت برا المشروع | يقرأ العقد ويكتب شاشته في ملف مؤقت برا المشروع |
| المرحلة 2 | يكتب الـ Services الثلاثة كاملة | يكتب `main_nav_screen.dart` و `category_chip.dart` | يسحب الهيكل ويكمل شاشته بالـ Services المتاحة (لو لسه stub، الـ Data هتيجي بعدين) |
| المرحلة 3 | يعلن في الجروب "الأساس جاهز" ويكمل الـ Splash و Welcome | يكمل Explore بالـ Services الحقيقية | يجربوا شاشاتهم على البيانات الحقيقية |
| الختام | يعمل merge لـ Splash و Welcome | يخلص Explore والـ Navigation | عضو 3 يعمل اختبار كامل (QA) |

**ملحوظة:** الهيكل الأولي بيتعمل بـ stubs (ملفات فيها الـ class بالاسم وجسم فاضي)، عشان المشروع يعمل compile من البداية والكل يبدأ شغله من غير ما يستنى حد.

---

## 6. تفاصيل كل عضو

### عضو 1 (محمد أيدن) — الأساس + الـ API + Splash + Welcome

**ملفاتك:** `pubspec.yaml`، `AndroidManifest.xml`، `main.dart`، `app_theme.dart`، `app_routes.dart`، `product.dart`، `cart_item.dart`، `product_api_service.dart`، `explore_api_service.dart`، `cart_service.dart`، `splash_screen.dart`، `welcome_screen.dart`.

**الخطوات:**

1. **الهيكل:** اعمل المشروع، وأضف `http`، وإذن `INTERNET`، والثيم، والـ Models كاملين، و`main.dart` بالـ routes. بعدها اعمل كل الملفات والفولدرات بالأسماء بالظبط، وكل Service فيها الدالة بالتوقيع الكامل وجسم فاضي، وكل Screen فيها `Scaffold` فاضي وconstructor بـ `const`. ارفع على GitHub، وقول "الهيكل جاهز".
2. **الـ Services الثلاثة كاملة** بالشكل اللي في القسم 4.4. ده أهم شغل، لأن الكل بيعتمد عليه.
3. بعد ما ترفع الـ Services، قول في الجروب "الأساس جاهز".
4. `app_routes.dart`: الـ Map فيها الـ routes الأربعة (`/`، `/welcome`، `/main`، `/details`). الـ Skeleton فيه الـ Map دي بالشكل النهائي، وإنت مسؤول عنها من دلوقتي.
5. **`splash_screen.dart` (البونص):**
   - `StatefulWidget` مع `SingleTickerProviderStateMixin` و `AnimationController`.
   - `ScaleTransition` و `FadeTransition` على أيقونة واسم ShopEase.
   - `Timer` ينقل بـ `Navigator.pushReplacementNamed(context, '/welcome')`.
   - في `dispose()` اقفل `controller.dispose()` و `timer.cancel()`.
6. **`welcome_screen.dart`:**
   - شاشة ترحيبية بتظهر بعد الـ `SplashScreen`.
   - تعرض رسالة ترحيب واسم التطبيق ووصف بسيط عنه بألوان `AppTheme`.
   - فيها زرار ينقل للشاشة الرئيسية باستخدام `Navigator.pushReplacementNamed(context, '/main')`.

**تعريف الانتهاء:**

- [X] الهيكل اترفع وبيعمل compile.
- [X] `Product.fromJson` شغال على رد DummyJSON الحقيقي.
- [X] الـ 3 Services بيرجعوا بيانات حقيقية، وبيرموا `Exception` لو فشلوا.
- [X] كل دوال `CartService` شغالة.
- [X] الـ Splash بيشتغل بالأنيميشن، وبيروح لـ `/welcome`، ومفيش memory leak.
- [X] شاشة `WelcomeScreen` بتظهر بعد الـ Splash وزرارها بينقل لـ `/main`.
- [X] عملت "الأساس جاهز" في الجروب.

---

### عضو 2 (محمد جمال) — الـ Navigation + Explore

**ملفاتك:** `main_nav_screen.dart`، `explore_screen.dart`، `category_chip.dart`.

**الخطوات:**

1. `main_nav_screen.dart`:
   - `Scaffold` فيه `BottomNavigationBar` بـ 3 تابات: Home و Explore و Cart & Favorites.
   - التبديل بـ `setState` و `body: _screens[_currentIndex]`.
   - **ممنوع `IndexedStack`**، عشان السلة تتحدث كل مرة تفتح التاب.
2. `category_chip.dart`: `StatelessWidget` بـ `AnimatedContainer` يغير اللون والإطار لما `selected` تتغير.
3. `explore_screen.dart`:
   - `Form` بـ `GlobalKey<FormState>` و `TextFormField` للبحث. الـ Validation: مش فاضي، وعلى الأقل حرفين.
   - صف أفقي للفئات: `ListView` بـ `scrollDirection: Axis.horizontal` جوه `SizedBox(height: 44)`، وكل عنصر `CategoryChip`.
   - نتايج البحث والفئات جوه `Expanded` بـ `FutureBuilder`: Loading، و Error مع Retry (بالنمط في القسم 4.5)، و"لا توجد نتائج" لو القايمة فاضية.
   - كل نتيجة `Card` فيه صورة جوه `Hero`، والاسم، والسعر.
   - الضغط على نتيجة ينقل لـ `/details` مع `arguments: product`.

**تعريف الانتهاء:**

- [X] التنقل بين التابات الـ 3 شغال، والسلة بتتحدث لما تفتح تابها.
- [X] Validation شغال: البحث الفاضي، والبحث بحرف واحد.
- [X] الفئات بتتبدل، والـ chip المختار بيتحرك بالـ AnimatedContainer.
- [X] Loading، و Error مع Retry، و"لا توجد نتائج" كلهم شغالين.
- [X] الضغط على نتيجة ينقل لـ Details، والـ Hero شغال.

---

### عضو 3 — الرئيسية (Home) + الـ QA

**ملفاتك:** `home_screen.dart`، `product_card.dart`.

**الخطوات:**

1. `product_card.dart`: `Card` فيه `Stack`. الصورة جوه `Hero`، وشارة التقييم فوقها. الاسم والسعر بـ `TextOverflow.ellipsis`.
2. `home_screen.dart`:
   - `FutureBuilder` على `ProductApiService.getAllProducts()`، والـ Future في متغير `_future` جوه الـ State.
   - Loading، و Error مع Retry (بالنمط في القسم 4.5)، و `GridView` عمودين.
   - الضغط على كارت ينقل لـ `/details` مع `arguments: product`.

**تعريف الانتهاء:**

- [ ] الـ Loading بيظهر، والمنتجات بتتحمل.
- [ ] اقفل النت ← تظهر رسالة و Retry. افتح النت ← Retry يجيب البيانات.
- [ ] الـ Grid عمودين من غير Overflow.
- [ ] الـ Hero شغال على الصورة.
- [ ] الضغط ينقل لـ Details بالمنتج الصح.

**بعد ما تخلص:** انت مسؤول عن الـ QA للمشروع كله (القسم 9).

---

### عضو 4 — شاشة التفاصيل (Details)

**ملفاتك:** `details_screen.dart`، `quantity_selector.dart`.

**الخطوات:**

1. `quantity_selector.dart`: `Row` فيه زرار `-` والرقم وزرار `+`. الحد الأدنى 1، والأقصى `maxQuantity`. بيبعت القيمة الجديدة لـ `onChanged`.
2. `details_screen.dart`:
   - استلام المنتج من `arguments` كـ `Product`.
   - `SingleChildScrollView` عشان ميحصلش Overflow.
   - الصورة جوه `Hero(tag: 'product-${product.id}')`.
   - الاسم والسعر والتقييم والمخزون والوصف بـ `Column` و `Row` و `Padding` و `Text` styles.
   - زرار المفضلة: `AnimatedContainer` بيغير اللون والإطار، وبيستدعي `CartService.toggleFavorite(product)` جوه `setState`.
   - `QuantitySelector`، وزرار "Add to Cart": بيعرض `product.price * _qty`، وبيستدعي `CartService.addToCart(product, quantity: _qty)`، وبيطلع `SnackBar`.
   - نص "تمت الإضافة للسلة ✓" بيظهر بـ `AnimatedOpacity` بعد الإضافة.
   - زرار "Shipping & Warranty": بيفتح `showModalBottomSheet` فيه نص ثابت.

**تعريف الانتهاء:**

- [ ] الشاشة بتقرأ المنتج من الـ arguments وبتعرض بياناته صح.
- [ ] الـ Hero شغال من Home و Explore لحد الصورة.
- [ ] زرار المفضلة بيتغير بالـ AnimatedContainer، والحالة بتتحفظ في `CartService`.
- [ ] الكمية من 1 لحد `stock`، ومش بتعدي.
- [ ] Add to Cart: السعر الإجمالي صح، و`SnackBar` بيظهر، ونص "تمت الإضافة" بيظهر بـ AnimatedOpacity.
- [ ] الـ BottomSheet بيفتح ويتقفل.

---

### عضو 5 — السلة والمفضلة (Cart & Favorites)

**ملفاتك:** `cart_favorites_screen.dart`.

**الخطوات:**

1. `DefaultTabController` بتابين: **Cart** و **Favorites**، والـ `TabBar` في الـ AppBar.
2. **تاب السلة:**
   - `ListView.builder` على `CartService.cartItems`. كل عنصر `Card` فيه الصورة والاسم والسعر، وأزرار `+` و `-` بتستدعي `updateQuantity` جوه `setState`، وزرار حذف.
   - الحذف بيفتح `AlertDialog` للتأكيد، وبعد الموافقة بيستدعي `removeFromCart` جوه `setState`.
   - تحت القايمة: الإجمالي من `getTotalPrice()`، وزرار Checkout بيفتح `AlertDialog` للتأكيد. بعد الموافقة بيستدعي `clearCart()` ويطلع `SnackBar`.
3. **تاب المفضلة:**
   - `ListView.builder` على `CartService.favorites`، وزرار قلب بيشيل المنتج بـ `toggleFavorite` جوه `setState`.
   - الضغط على منتج ينقل لـ `/details` مع `arguments`. ولما ترجع، استخدم `await Navigator.pushNamed(...)` واعمل `setState(() {})` عشان التغيير يظهر فوراً.
4. لو أي قايمة فاضية، اعرض `Text` بسيط يقول إنها فاضية.
5. **ممنوع Hero هنا.**

**تعريف الانتهاء:**

- [ ] الـ TabBar بتابين، وكل تاب فيه Empty state لو فاضي.
- [ ] زرار `+` و `-` بيحدّث الكمية والإجمالي فوراً.
- [ ] الحذف بيطلب تأكيد، والإلغاء مش بيحذف.
- [ ] Checkout بيطلب تأكيد، ويفضّي السلة، ويطلع `SnackBar`.
- [ ] زرار القلب بيشيل من المفضلة فوراً.
- [ ] الضغط على منتج ينقل لـ Details، ولما ترجع الشاشة بتتحدث.

---

## 7. طريقة الشغل (عشان نشتغل بسرعة من غير تدخل)

- **أول حاجة تعملها:** `git pull`، وبعدها اضبط `git config user.name` و `user.email` بحسابك الشخصي.
- **الشغل على `main` مباشرة:** مفيش branches. كل واحد بيعدّل ملفاته بس، فمفيش تعارض. اعمل `git pull` قبل كل `push`.
- **كل commit بحسابك الشخصي على GitHub:** ده اللي بيتقيم بيه فردياً.
- **Commit صغير ومتكرر:** كل ما تخلص جزء، ارفعه.
- **قبل أي push:** شغّل `flutter analyze` على ملفاتك، ومفيش errors.
- **لو لقيت مشكلة في ملف غيرك:** اكتب في الجروب اسم الملف والسطر والمشكلة، وصاحب الملف يصلحها. **متلمسوش.**
- **لو الـ Service لسه stub:** اشتغل على الواجهة عادي، والبيانات هتيجي لما الـ Service يتملى. مش لازم تستنى.
- **تغيير في العقد:** الجروب كله يوافق الأول، ومتغيرهوش لوحدك.
- **كل ما تخلص جزء:** سطر واحد في الجروب: "خلصت X".

---

## 8. قواعد الكود

- كل شاشة فيها `Scaffold` و `AppBar`.
- ممنوع الـ Overflow: `SingleChildScrollView` للشاشات الطويلة، و `Expanded` مع `TextOverflow.ellipsis` للنصوص جنب بعض.
- أي `AnimationController` أو `TextEditingController` أو `Timer` لازم يتعمله `dispose` أو `cancel`.
- الألوان من `app_theme.dart` بس، عشان التطبيق يبان حتة واحدة.
- الـ `http` في `services/` بس.
- الـ Error بيتعمل جوه كل شاشة بنفس النمط (القسم 4.5)، مش Widget مشتركة.

---

## 9. اختبار قبل التسليم (QA — عضو 3)

بعد ما كل الأعضاء يخلصوا ويعملوا push، عضو 3 بيعمل `git pull` وبيشغل الاختبار ده كله. أي مشكلة بيكتبها في الجروب لصاحب الشاشة.

- [ ] Splash بيشتغل بالأنيميشن، وبيروح لـ Welcome، والضغط على الزرار بينقل لـ Home.
- [ ] Home: المنتجات بتتحمل مع Loading. اقفل النت ← رسالة و Retry. افتح النت ← Retry يشتغل.
- [ ] اضغط على منتج ← الصورة بتتحرك بـ Hero، والبيانات صح في Details.
- [ ] Details: الكمية مش بتنزل عن 1 ولا تعدي المخزون. المفضلة بتظهر في تاب Favorites. Add to Cart بيطلع SnackBar.
- [ ] Explore: البحث الفاضي ← رسالة Validation. "phone" ← نتائج. اختار فئة ← نتائج الفئة. اقفل النت ← Retry.
- [ ] Cart: زوّد وقلل الكمية، واحذف بعد التأكيد، والإجمالي يتحدث، وCheckout يفضّي السلة.
- [ ] الـ BottomNavigationBar بيتنقل بين الـ 3 تابات من غير مشاكل، والسلة بتتحدث لما تفتح تابها.
- [ ] `flutter analyze` من غير أخطاء، والتطبيق شغال على شاشة صغيرة من غير أي Overflow.
- [ ] التطبيق بيشتغل من غير Exceptions في الـ console.
