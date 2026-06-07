# Refactoring Rules

### تعظيم الوراثة وإعادة الاستخدام

افحص جميع الملفات داخل:

```text
lib/
features/
shared/
core/
```

وابحث عن أي كود متكرر بين صفحتين أو أكثر، بما في ذلك:

* FutureBuilder
* StreamBuilder
* ChangeNotifierProvider
* Consumer
* Loading States
* Error States
* Empty States
* Dialogs
* Bottom Sheets
* AppBars
* Headers
* Cards
* Lists
* Forms
* Buttons
* Animations
* Navigation Helpers
* Firebase Calls
* Validation Logic
* Async Operations

إذا كان نفس النمط مستخدمًا في أكثر من مكان:

1. استخدم أولًا الملفات الموجودة حاليًا داخل المشروع.
2. إذا كان هناك Base Class موجودة فاجعل الصفحات ترث منها.
3. إذا كان هناك Shared Widget موجود فاستعمله بدل تكرار الكود.
4. إذا كان هناك Mixin موجود فاستعمله.
5. إذا كان هناك Extension موجود فاستعمله.
6. إذا كان هناك Theme Token موجود فاستعمله.

### بالنسبة لـ FutureBuilder و StreamBuilder

إذا وجدت نفس الشكل التالي متكررًا:

```dart
FutureBuilder(
  future: ...,
  builder: ...
)
```

أو:

```dart
StreamBuilder(
  stream: ...,
  builder: ...
)
```

فابحث أولًا عن Widget أو Base موجودة بالفعل داخل المشروع يمكن إعادة استخدامها.

إذا كان هناك LoadingGuard أو BasePage أو أي Shared Widget تؤدي نفس الغرض، استخدمها بدل تكرار الكود.

### قاعدة مهمة

لا تنقل الكود إلى صفحة أخرى.

لا تنسخ الكود بين الصفحات.

اجعل الصفحة تعتمد على:

* Base Classes
* Shared Widgets
* Theme System
* Existing Mixins
* Existing Helpers

بحيث إذا تم تعديل السلوك المشترك في مكان واحد، ينعكس على جميع الصفحات التي تستخدمه.

### تنبيه

**مش كل FutureBuilder لازم يورث**. إذا كانت الصفحة تجيب بيانات مختلفة تمامًا عن صفحة أخرى، فالوراثة هنا لن تفيد. المطلوب هو استخراج **السلوك أو الواجهة المشتركة** فقط، وليس إجبار كل الصفحات على استخدام نفس FutureBuilder. هذا ما تفعله المشاريع الكبيرة عادةً.
