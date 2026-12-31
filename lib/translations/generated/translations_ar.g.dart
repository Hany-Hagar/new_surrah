///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'translations.g.dart';

// Path: <root>
class TranslationsAr with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsAr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ar,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ar>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsAr _root = this; // ignore: unused_field

	@override 
	TranslationsAr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsAr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$categories$ar categories = _Translations$categories$ar._(_root);
	@override late final _Translations$core$ar core = _Translations$core$ar._(_root);
	@override late final _Translations$failure$ar failure = _Translations$failure$ar._(_root);
	@override late final _Translations$home$ar home = _Translations$home$ar._(_root);
	@override late final _Translations$layout$ar layout = _Translations$layout$ar._(_root);
	@override late final _Translations$on_boarding$ar on_boarding = _Translations$on_boarding$ar._(_root);
	@override late final _Translations$settings$ar settings = _Translations$settings$ar._(_root);
	@override late final _Translations$setup$ar setup = _Translations$setup$ar._(_root);
	@override late final _Translations$splash$ar splash = _Translations$splash$ar._(_root);
	@override late final _Translations$transactions$ar transactions = _Translations$transactions$ar._(_root);
}

// Path: categories
class _Translations$categories$ar implements Translations$categories$en {
	_Translations$categories$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$categories$iconSections$ar iconSections = _Translations$categories$iconSections$ar._(_root);
	@override String get title => 'الفئات';
	@override late final _Translations$categories$manageCategory$ar manageCategory = _Translations$categories$manageCategory$ar._(_root);
	@override Map<String, String> get categories => {
		'home': 'بيت',
		'food': 'طعام',
		'gift': 'هدايا',
		'health': 'صحة',
		'salary': 'راتب',
		'bills': 'فواتير',
		'shopping': 'تسوق',
		'business': 'تجارة',
		'transport': 'مواصلات',
		'entertainment': 'ترفيه',
	};
}

// Path: core
class _Translations$core$ar implements Translations$core$en {
	_Translations$core$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get brand => 'صُرَّة';
	@override String get skip => 'تخطي';
	@override String get next => 'التالي';
	@override String get getStarted => 'ابدأ';
	@override String get amountHint => '٠';
	@override late final _Translations$core$date$ar date = _Translations$core$date$ar._(_root);
	@override late final _Translations$core$timePicker$ar timePicker = _Translations$core$timePicker$ar._(_root);
}

// Path: failure
class _Translations$failure$ar implements Translations$failure$en {
	_Translations$failure$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$failure$drift$ar drift = _Translations$failure$drift$ar._(_root);
}

// Path: home
class _Translations$home$ar implements Translations$home$en {
	_Translations$home$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get appName => 'صُرّة';
	@override late final _Translations$home$balance$ar balance = _Translations$home$balance$ar._(_root);
	@override late final _Translations$home$totals$ar totals = _Translations$home$totals$ar._(_root);
	@override late final _Translations$home$actions$ar actions = _Translations$home$actions$ar._(_root);
	@override late final _Translations$home$recent$ar recent = _Translations$home$recent$ar._(_root);
	@override String get offlineNote => 'كل حاجة محفوظة على جهازك — التطبيق شغال من غير إنترنت';
}

// Path: layout
class _Translations$layout$ar implements Translations$layout$en {
	_Translations$layout$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get home => 'الرئيسية';
	@override String get categories => 'الفئات';
	@override String get transactions => 'الحركات';
	@override String get reports => 'التقارير';
	@override String get settings => 'الإعدادات';
}

// Path: on_boarding
class _Translations$on_boarding$ar implements Translations$on_boarding$en {
	_Translations$on_boarding$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$on_boarding$welcome$ar welcome = _Translations$on_boarding$welcome$ar._(_root);
	@override late final _Translations$on_boarding$offline$ar offline = _Translations$on_boarding$offline$ar._(_root);
	@override late final _Translations$on_boarding$reports$ar reports = _Translations$on_boarding$reports$ar._(_root);
}

// Path: settings
class _Translations$settings$ar implements Translations$settings$en {
	_Translations$settings$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'الإعدادات';
	@override late final _Translations$settings$theme$ar theme = _Translations$settings$theme$ar._(_root);
	@override late final _Translations$settings$language$ar language = _Translations$settings$language$ar._(_root);
	@override late final _Translations$settings$currency$ar currency = _Translations$settings$currency$ar._(_root);
	@override late final _Translations$settings$privacy$ar privacy = _Translations$settings$privacy$ar._(_root);
	@override late final _Translations$settings$notification$ar notification = _Translations$settings$notification$ar._(_root);
	@override late final _Translations$settings$data$ar data = _Translations$settings$data$ar._(_root);
	@override late final _Translations$settings$about$ar about = _Translations$settings$about$ar._(_root);
}

// Path: setup
class _Translations$setup$ar implements Translations$setup$en {
	_Translations$setup$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$setup$customize$ar customize = _Translations$setup$customize$ar._(_root);
	@override late final _Translations$setup$categories$ar categories = _Translations$setup$categories$ar._(_root);
	@override late final _Translations$setup$notification$ar notification = _Translations$setup$notification$ar._(_root);
	@override late final _Translations$setup$balance$ar balance = _Translations$setup$balance$ar._(_root);
}

// Path: splash
class _Translations$splash$ar implements Translations$splash$en {
	_Translations$splash$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get tagline => 'كل جنيه في مكانه';
}

// Path: transactions
class _Translations$transactions$ar implements Translations$transactions$en {
	_Translations$transactions$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'الحركات';
	@override late final _Translations$transactions$manage$ar manage = _Translations$transactions$manage$ar._(_root);
}

// Path: categories.iconSections
class _Translations$categories$iconSections$ar implements Translations$categories$iconSections$en {
	_Translations$categories$iconSections$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get home => 'بيت';
	@override String get income => 'دخل';
	@override String get shopping => 'تسوق';
	@override String get transport => 'مواصلات';
	@override String get foodDrink => 'طعام وشراب';
	@override String get healthFitness => 'صحة ولياقة';
	@override String get billsServices => 'فواتير وخدمات';
	@override String get entertainmentLearning => 'ترفيه وتعلّم';
}

// Path: categories.manageCategory
class _Translations$categories$manageCategory$ar implements Translations$categories$manageCategory$en {
	_Translations$categories$manageCategory$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get save => 'حفظ';
	@override String get name => 'الاسم';
	@override String get type => 'النوع';
	@override String get income => 'دخل';
	@override String get color => 'اللون';
	@override String get update => 'تحديث';
	@override String get expense => 'مصروف';
	@override String get icon => 'الأيقونة';
	@override String get newTitle => 'فئة جديدة';
	@override String get editTitle => 'تعديل الفئة';
	@override String get nameHint => 'أدخل اسم الفئة';
	@override String get saved => 'تم حفظ الفئة بنجاح';
	@override String get previewHint => 'هكذا هتظهر في الفئات';
	@override String get subtitle => 'سمّها واختار شكلها ولونها';
}

// Path: core.date
class _Translations$core$date$ar implements Translations$core$date$en {
	_Translations$core$date$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get today => 'اليوم';
	@override String get yesterday => 'أمس';
}

// Path: core.timePicker
class _Translations$core$timePicker$ar implements Translations$core$timePicker$en {
	_Translations$core$timePicker$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'اختر الوقت';
	@override String get confirm => 'تم';
	@override String get cancel => 'إلغاء';
	@override String get hour => 'الساعة';
	@override String get minute => 'الدقيقة';
	@override String get reminder => 'وقت التنبيه';
	@override String get reminderSubtitle => 'اضغط لتغيير وقت التنبيه';
	@override String get repeatDays => 'أيام التكرار';
	@override String get repeatDaysSubtitle => 'اختار الأيام اللي تحب يوصلك فيها التنبيه';
}

// Path: failure.drift
class _Translations$failure$drift$ar implements Translations$failure$drift$en {
	_Translations$failure$drift$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get unique => 'هذه البيانات موجودة بالفعل';
	@override String get foreignKey => 'هذه البيانات مرتبطة بسجلات أخرى';
	@override String get notNull => 'يرجى ملء جميع الحقول المطلوبة';
	@override String get check => 'القيمة المدخلة غير صالحة';
	@override String get trigger => 'تم رفض العملية بسبب قواعد قاعدة البيانات';
	@override String get constraint => 'البيانات المدخلة مخالفة لقواعد قاعدة البيانات';
	@override String get locked => 'قاعدة البيانات مشغولة، حاول مرة أخرى';
	@override String get interrupted => 'تم إيقاف العملية قبل اكتمالها';
	@override String get closed => 'تم إغلاق الاتصال بقاعدة البيانات';
	@override String get timeout => 'استغرقت العملية وقتاً أطول من المتوقع';
	@override String get readOnly => 'فشل حفظ البيانات، قاعدة البيانات للقراءة فقط';
	@override String get diskFull => 'مساحة التخزين ممتلئة';
	@override String get corrupted => 'ملف قاعدة البيانات تالف';
	@override String get notDatabase => 'الملف ليس قاعدة بيانات صالحة';
	@override String get cannotOpen => 'فشل الاتصال بقاعدة البيانات';
	@override String get permission => 'لا توجد صلاحية للوصول إلى البيانات';
	@override String get io => 'حدث خطأ أثناء قراءة أو كتابة البيانات';
	@override String get outOfMemory => 'لا توجد ذاكرة كافية لإتمام العملية';
	@override String get missingSchema => 'بنية قاعدة البيانات غير مكتملة، يرجى تحديث التطبيق';
	@override String get syntax => 'فشل تنفيذ الاستعلام';
	@override String get query => 'فشل تنفيذ الاستعلام';
	@override String get notFound => 'البيانات غير موجودة';
	@override String get invalidData => 'البيانات المدخلة غير صالحة';
	@override String get rollback => 'تعذر التراجع عن العملية';
}

// Path: home.balance
class _Translations$home$balance$ar implements Translations$home$balance$en {
	_Translations$home$balance$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get currentBalance => 'الرصيد الحالي';
	@override String get vsLastMonth => 'عن الشهر اللي فات';
}

// Path: home.totals
class _Translations$home$totals$ar implements Translations$home$totals$en {
	_Translations$home$totals$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get income => 'الدخل';
	@override String get expense => 'المصروف';
}

// Path: home.actions
class _Translations$home$actions$ar implements Translations$home$actions$en {
	_Translations$home$actions$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get addExpense => 'مصروف';
	@override String get addIncome => 'دخل';
}

// Path: home.recent
class _Translations$home$recent$ar implements Translations$home$recent$en {
	_Translations$home$recent$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'آخر الحركات';
	@override String get viewAll => 'الكل';
}

// Path: on_boarding.welcome
class _Translations$on_boarding$welcome$ar implements Translations$on_boarding$welcome$en {
	_Translations$on_boarding$welcome$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'أهلاً بيك في صُرّة';
	@override String get description => 'سجّل مصروفك ودخلك في ثواني، وشوف فلوسك رايحة فين.';
}

// Path: on_boarding.offline
class _Translations$on_boarding$offline$ar implements Translations$on_boarding$offline$en {
	_Translations$on_boarding$offline$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'كل حاجة على جهازك';
	@override String get description => 'مفيش تسجيل دخول ولا أكونت ولا سيرفر. بياناتك ملكك لوحدك، والتطبيق شغال من غير نت.';
	@override String get note => 'لو مسحت التطبيق، البيانات بتروح معاه.';
}

// Path: on_boarding.reports
class _Translations$on_boarding$reports$ar implements Translations$on_boarding$reports$en {
	_Translations$on_boarding$reports$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'شوف فلوسك رايحة فين';
	@override String get description => 'تقارير باليوم والأسبوع والشهر، وكل فئة بنسبتها من اللي صرفته.';
}

// Path: settings.theme
class _Translations$settings$theme$ar implements Translations$settings$theme$en {
	_Translations$settings$theme$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get header => 'المظهر';
	@override String get title => 'الوضع';
	@override String get subtitle => 'فاتح · غامق · حسب النظام';
	@override String get light => 'فاتح';
	@override String get dark => 'غامق';
	@override String get system => 'النظام';
}

// Path: settings.language
class _Translations$settings$language$ar implements Translations$settings$language$en {
	_Translations$settings$language$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get header => 'اللغة';
	@override String get title => 'لغة التطبيق';
	@override String get subtitle => 'عربي مصري · الاتجاه من اليمين';
}

// Path: settings.currency
class _Translations$settings$currency$ar implements Translations$settings$currency$en {
	_Translations$settings$currency$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get header => 'العملة';
	@override String get title => 'العملة';
}

// Path: settings.privacy
class _Translations$settings$privacy$ar implements Translations$settings$privacy$en {
	_Translations$settings$privacy$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get header => 'الخصوصية';
	@override late final _Translations$settings$privacy$app_lock$ar app_lock = _Translations$settings$privacy$app_lock$ar._(_root);
	@override late final _Translations$settings$privacy$screenshot$ar screenshot = _Translations$settings$privacy$screenshot$ar._(_root);
}

// Path: settings.notification
class _Translations$settings$notification$ar implements Translations$settings$notification$en {
	_Translations$settings$notification$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get header => 'التنبيهات';
	@override late final _Translations$settings$notification$enable$ar enable = _Translations$settings$notification$enable$ar._(_root);
	@override late final _Translations$settings$notification$schedule$ar schedule = _Translations$settings$notification$schedule$ar._(_root);
	@override late final _Translations$settings$notification$days$ar days = _Translations$settings$notification$days$ar._(_root);
}

// Path: settings.data
class _Translations$settings$data$ar implements Translations$settings$data$en {
	_Translations$settings$data$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get header => 'بياناتك';
	@override late final _Translations$settings$data$backup$ar backup = _Translations$settings$data$backup$ar._(_root);
	@override late final _Translations$settings$data$clear$ar clear = _Translations$settings$data$clear$ar._(_root);
}

// Path: settings.about
class _Translations$settings$about$ar implements Translations$settings$about$en {
	_Translations$settings$about$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get header => 'عن التطبيق';
	@override String get title => 'عن صُرّة';
	@override String get name => 'صُرّة';
	@override String get tagline => 'كل جنيه في مكانه';
	@override String version({required Object version}) => 'الإصدار ${version} · من غير إنترنت';
	@override String get description => 'صُرّة بيلمّ مصاريفك في مكان واحد: سجّل كل حركة، قسّمها على الفئات، وشوف تقريرك آخر الشهر. مفيش أكونت ومفيش تسجيل دخول، وكل حاجة بتفضل على جهازك.';
	@override String get offline_note => 'مفيش أكونت ومفيش تسجيل دخول، كل حاجة على الجهاز.';
	@override String made_by({required Object version}) => 'صُنع بواسطة Hany Hagar · الإصدار ${version}';
	@override String get share_header => 'شارك وقيّم';
	@override late final _Translations$settings$about$rate$ar rate = _Translations$settings$about$rate$ar._(_root);
	@override late final _Translations$settings$about$share$ar share = _Translations$settings$about$share$ar._(_root);
	@override String get legal_header => 'قانوني';
	@override late final _Translations$settings$about$privacy$ar privacy = _Translations$settings$about$privacy$ar._(_root);
	@override late final _Translations$settings$about$terms$ar terms = _Translations$settings$about$terms$ar._(_root);
}

// Path: setup.customize
class _Translations$setup$customize$ar implements Translations$setup$customize$en {
	_Translations$setup$customize$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'تخصيص';
	@override String get description => 'اللغة، والسمة، والعملة والقفل. يمكنك تغييرها لاحقاً.';
}

// Path: setup.categories
class _Translations$setup$categories$ar implements Translations$setup$categories$en {
	_Translations$setup$categories$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'الفئات';
	@override String get description => 'اضغط على الفئة لتظهر أو تختفي.';
	@override String get add => 'إضافة فئة جديدة';
}

// Path: setup.notification
class _Translations$setup$notification$ar implements Translations$setup$notification$en {
	_Translations$setup$notification$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'التنبيه اليومي';
	@override String get description => 'اختر الوقت والأيام، وتقدر تغيّره بعدين.';
	@override late final _Translations$setup$notification$enable$ar enable = _Translations$setup$notification$enable$ar._(_root);
	@override late final _Translations$setup$notification$time$ar time = _Translations$setup$notification$time$ar._(_root);
	@override late final _Translations$setup$notification$days$ar days = _Translations$setup$notification$days$ar._(_root);
}

// Path: setup.balance
class _Translations$setup$balance$ar implements Translations$setup$balance$en {
	_Translations$setup$balance$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'رصيدك الحالي';
	@override String get description => 'اكتب معاك كام دلوقتي، وقدر تسيبه فاضي ويبقى صفر.';
	@override String get hint => '0';
}

// Path: transactions.manage
class _Translations$transactions$manage$ar implements Translations$transactions$manage$en {
	_Translations$transactions$manage$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get newTransaction => 'حركة جديدة';
	@override String get editTransaction => 'تعديل الحركة';
	@override String get expense => 'مصروف';
	@override String get income => 'دخل';
	@override String get amount => 'المبلغ';
	@override String get category => 'الفئة';
	@override String get date => 'التاريخ';
	@override String get today => 'اليوم';
	@override String get note => 'ملاحظة';
	@override String get optional => 'اختياري';
	@override String get noteHint => 'أضف ملاحظة (اختياري)';
	@override String get save => 'حفظ';
	@override String get amountRequired => 'أدخل مبلغًا أكبر من صفر';
	@override String get categoryRequired => 'اختر فئة';
}

// Path: settings.privacy.app_lock
class _Translations$settings$privacy$app_lock$ar implements Translations$settings$privacy$app_lock$en {
	_Translations$settings$privacy$app_lock$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'قفل التطبيق';
	@override String get subtitle => 'اطلب البصمة أو رمز القفل عند فتح التطبيق';
}

// Path: settings.privacy.screenshot
class _Translations$settings$privacy$screenshot$ar implements Translations$settings$privacy$screenshot$en {
	_Translations$settings$privacy$screenshot$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'منع لقطة الشاشة';
	@override String get subtitle => 'منع لقطات الشاشة وتسجيلها وإخفاء التطبيق في المهام';
}

// Path: settings.notification.enable
class _Translations$settings$notification$enable$ar implements Translations$settings$notification$enable$en {
	_Translations$settings$notification$enable$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'التنبيه اليومي';
	@override String get subtitle => 'بيفكرك تسجل مصاريف اليوم';
}

// Path: settings.notification.schedule
class _Translations$settings$notification$schedule$ar implements Translations$settings$notification$schedule$en {
	_Translations$settings$notification$schedule$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'موعد التنبيه';
	@override String get subtitle => 'حدد الوقت والأيام';
	@override String get not_set => 'غير محدد';
}

// Path: settings.notification.days
class _Translations$settings$notification$days$ar implements Translations$settings$notification$days$en {
	_Translations$settings$notification$days$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get every_day => 'كل الأيام';
	@override String get none => 'مفيش أيام';
	@override String get separator => '، ';
	@override String get note => 'التنبيه بيشتغل في الأيام المختارة بس.';
	@override String get sat => 'سبت';
	@override String get sun => 'أحد';
	@override String get mon => 'اثن';
	@override String get tue => 'ثلا';
	@override String get wed => 'أرب';
	@override String get thu => 'خمي';
	@override String get fri => 'جمع';
}

// Path: settings.data.backup
class _Translations$settings$data$backup$ar implements Translations$settings$data$backup$en {
	_Translations$settings$data$backup$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'نسخة احتياطية';
	@override String get subtitle => 'ملف على جهازك أو على Drive بتاعك';
	@override String get description => 'نسخة واحدة فيها كل الحركات والفئات.';
	@override late final _Translations$settings$data$backup$device$ar device = _Translations$settings$data$backup$device$ar._(_root);
	@override late final _Translations$settings$data$backup$drive$ar drive = _Translations$settings$data$backup$drive$ar._(_root);
	@override String get last => 'آخر نسخة';
}

// Path: settings.data.clear
class _Translations$settings$data$clear$ar implements Translations$settings$data$clear$en {
	_Translations$settings$data$clear$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'مسح كل البيانات';
	@override String get subtitle => 'بروح خلاص - مفيش رجوع';
	@override String get confirm_title => 'تمسح كل بياناتك؟';
	@override String get confirm_description => 'هتتمسح كل الحركات والفئات والإعدادات من الجهاز، ومش هتقدر ترجعها. لو عاوز احتفظ بيها، اعمل نسخة احتياطية الأول.';
	@override String get confirm => 'امسح كل حاجة';
	@override String get cancel => 'إلغاء';
}

// Path: settings.about.rate
class _Translations$settings$about$rate$ar implements Translations$settings$about$rate$en {
	_Translations$settings$about$rate$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'قيّم صُرّة على Google Play';
	@override String get subtitle => 'لو عجبك التطبيق، التقييم بيساعدنا';
}

// Path: settings.about.share
class _Translations$settings$about$share$ar implements Translations$settings$about$share$en {
	_Translations$settings$about$share$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'شارك التطبيق';
	@override String get subtitle => 'ابعت اللينك لأصحابك';
}

// Path: settings.about.privacy
class _Translations$settings$about$privacy$ar implements Translations$settings$about$privacy$en {
	_Translations$settings$about$privacy$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'سياسة الخصوصية';
	@override String get subtitle => 'إيه اللي بنحتفظ بيه وإزاي';
}

// Path: settings.about.terms
class _Translations$settings$about$terms$ar implements Translations$settings$about$terms$en {
	_Translations$settings$about$terms$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'شروط الاستخدام';
	@override String get subtitle => 'قواعد استخدام التطبيق';
}

// Path: setup.notification.enable
class _Translations$setup$notification$enable$ar implements Translations$setup$notification$enable$en {
	_Translations$setup$notification$enable$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'التذكير اليومي';
	@override String get subtitle => 'يذكّرك تسجّل مصاريف اليوم';
}

// Path: setup.notification.time
class _Translations$setup$notification$time$ar implements Translations$setup$notification$time$en {
	_Translations$setup$notification$time$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'وقت';
}

// Path: setup.notification.days
class _Translations$setup$notification$days$ar implements Translations$setup$notification$days$en {
	_Translations$setup$notification$days$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'الأيام';
	@override List<String> get names => [
		'سبت',
		'أحد',
		'اثنين',
		'ثلاثاء',
		'أربعاء',
		'خميس',
		'جمعة',
	];
}

// Path: settings.data.backup.device
class _Translations$settings$data$backup$device$ar implements Translations$settings$data$backup$device$en {
	_Translations$settings$data$backup$device$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'حفظ على الجهاز';
	@override String get subtitle => 'ملف بيتحفظ في الموبايل';
}

// Path: settings.data.backup.drive
class _Translations$settings$data$backup$drive$ar implements Translations$settings$data$backup$drive$en {
	_Translations$settings$data$backup$drive$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'حفظ على Google Drive';
	@override String get subtitle => 'بيفتح اختيار الحساب';
}

/// The flat map containing all translations for locale <ar>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsAr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'categories.iconSections.home' => 'بيت',
			'categories.iconSections.income' => 'دخل',
			'categories.iconSections.shopping' => 'تسوق',
			'categories.iconSections.transport' => 'مواصلات',
			'categories.iconSections.foodDrink' => 'طعام وشراب',
			'categories.iconSections.healthFitness' => 'صحة ولياقة',
			'categories.iconSections.billsServices' => 'فواتير وخدمات',
			'categories.iconSections.entertainmentLearning' => 'ترفيه وتعلّم',
			'categories.title' => 'الفئات',
			'categories.manageCategory.save' => 'حفظ',
			'categories.manageCategory.name' => 'الاسم',
			'categories.manageCategory.type' => 'النوع',
			'categories.manageCategory.income' => 'دخل',
			'categories.manageCategory.color' => 'اللون',
			'categories.manageCategory.update' => 'تحديث',
			'categories.manageCategory.expense' => 'مصروف',
			'categories.manageCategory.icon' => 'الأيقونة',
			'categories.manageCategory.newTitle' => 'فئة جديدة',
			'categories.manageCategory.editTitle' => 'تعديل الفئة',
			'categories.manageCategory.nameHint' => 'أدخل اسم الفئة',
			'categories.manageCategory.saved' => 'تم حفظ الفئة بنجاح',
			'categories.manageCategory.previewHint' => 'هكذا هتظهر في الفئات',
			'categories.manageCategory.subtitle' => 'سمّها واختار شكلها ولونها',
			'categories.categories.home' => 'بيت',
			'categories.categories.food' => 'طعام',
			'categories.categories.gift' => 'هدايا',
			'categories.categories.health' => 'صحة',
			'categories.categories.salary' => 'راتب',
			'categories.categories.bills' => 'فواتير',
			'categories.categories.shopping' => 'تسوق',
			'categories.categories.business' => 'تجارة',
			'categories.categories.transport' => 'مواصلات',
			'categories.categories.entertainment' => 'ترفيه',
			'core.brand' => 'صُرَّة',
			'core.skip' => 'تخطي',
			'core.next' => 'التالي',
			'core.getStarted' => 'ابدأ',
			'core.amountHint' => '٠',
			'core.date.today' => 'اليوم',
			'core.date.yesterday' => 'أمس',
			'core.timePicker.title' => 'اختر الوقت',
			'core.timePicker.confirm' => 'تم',
			'core.timePicker.cancel' => 'إلغاء',
			'core.timePicker.hour' => 'الساعة',
			'core.timePicker.minute' => 'الدقيقة',
			'core.timePicker.reminder' => 'وقت التنبيه',
			'core.timePicker.reminderSubtitle' => 'اضغط لتغيير وقت التنبيه',
			'core.timePicker.repeatDays' => 'أيام التكرار',
			'core.timePicker.repeatDaysSubtitle' => 'اختار الأيام اللي تحب يوصلك فيها التنبيه',
			'failure.drift.unique' => 'هذه البيانات موجودة بالفعل',
			'failure.drift.foreignKey' => 'هذه البيانات مرتبطة بسجلات أخرى',
			'failure.drift.notNull' => 'يرجى ملء جميع الحقول المطلوبة',
			'failure.drift.check' => 'القيمة المدخلة غير صالحة',
			'failure.drift.trigger' => 'تم رفض العملية بسبب قواعد قاعدة البيانات',
			'failure.drift.constraint' => 'البيانات المدخلة مخالفة لقواعد قاعدة البيانات',
			'failure.drift.locked' => 'قاعدة البيانات مشغولة، حاول مرة أخرى',
			'failure.drift.interrupted' => 'تم إيقاف العملية قبل اكتمالها',
			'failure.drift.closed' => 'تم إغلاق الاتصال بقاعدة البيانات',
			'failure.drift.timeout' => 'استغرقت العملية وقتاً أطول من المتوقع',
			'failure.drift.readOnly' => 'فشل حفظ البيانات، قاعدة البيانات للقراءة فقط',
			'failure.drift.diskFull' => 'مساحة التخزين ممتلئة',
			'failure.drift.corrupted' => 'ملف قاعدة البيانات تالف',
			'failure.drift.notDatabase' => 'الملف ليس قاعدة بيانات صالحة',
			'failure.drift.cannotOpen' => 'فشل الاتصال بقاعدة البيانات',
			'failure.drift.permission' => 'لا توجد صلاحية للوصول إلى البيانات',
			'failure.drift.io' => 'حدث خطأ أثناء قراءة أو كتابة البيانات',
			'failure.drift.outOfMemory' => 'لا توجد ذاكرة كافية لإتمام العملية',
			'failure.drift.missingSchema' => 'بنية قاعدة البيانات غير مكتملة، يرجى تحديث التطبيق',
			'failure.drift.syntax' => 'فشل تنفيذ الاستعلام',
			'failure.drift.query' => 'فشل تنفيذ الاستعلام',
			'failure.drift.notFound' => 'البيانات غير موجودة',
			'failure.drift.invalidData' => 'البيانات المدخلة غير صالحة',
			'failure.drift.rollback' => 'تعذر التراجع عن العملية',
			'home.appName' => 'صُرّة',
			'home.balance.currentBalance' => 'الرصيد الحالي',
			'home.balance.vsLastMonth' => 'عن الشهر اللي فات',
			'home.totals.income' => 'الدخل',
			'home.totals.expense' => 'المصروف',
			'home.actions.addExpense' => 'مصروف',
			'home.actions.addIncome' => 'دخل',
			'home.recent.title' => 'آخر الحركات',
			'home.recent.viewAll' => 'الكل',
			'home.offlineNote' => 'كل حاجة محفوظة على جهازك — التطبيق شغال من غير إنترنت',
			'layout.home' => 'الرئيسية',
			'layout.categories' => 'الفئات',
			'layout.transactions' => 'الحركات',
			'layout.reports' => 'التقارير',
			'layout.settings' => 'الإعدادات',
			'on_boarding.welcome.title' => 'أهلاً بيك في صُرّة',
			'on_boarding.welcome.description' => 'سجّل مصروفك ودخلك في ثواني، وشوف فلوسك رايحة فين.',
			'on_boarding.offline.title' => 'كل حاجة على جهازك',
			'on_boarding.offline.description' => 'مفيش تسجيل دخول ولا أكونت ولا سيرفر. بياناتك ملكك لوحدك، والتطبيق شغال من غير نت.',
			'on_boarding.offline.note' => 'لو مسحت التطبيق، البيانات بتروح معاه.',
			'on_boarding.reports.title' => 'شوف فلوسك رايحة فين',
			'on_boarding.reports.description' => 'تقارير باليوم والأسبوع والشهر، وكل فئة بنسبتها من اللي صرفته.',
			'settings.title' => 'الإعدادات',
			'settings.theme.header' => 'المظهر',
			'settings.theme.title' => 'الوضع',
			'settings.theme.subtitle' => 'فاتح · غامق · حسب النظام',
			'settings.theme.light' => 'فاتح',
			'settings.theme.dark' => 'غامق',
			'settings.theme.system' => 'النظام',
			'settings.language.header' => 'اللغة',
			'settings.language.title' => 'لغة التطبيق',
			'settings.language.subtitle' => 'عربي مصري · الاتجاه من اليمين',
			'settings.currency.header' => 'العملة',
			'settings.currency.title' => 'العملة',
			'settings.privacy.header' => 'الخصوصية',
			'settings.privacy.app_lock.title' => 'قفل التطبيق',
			'settings.privacy.app_lock.subtitle' => 'اطلب البصمة أو رمز القفل عند فتح التطبيق',
			'settings.privacy.screenshot.title' => 'منع لقطة الشاشة',
			'settings.privacy.screenshot.subtitle' => 'منع لقطات الشاشة وتسجيلها وإخفاء التطبيق في المهام',
			'settings.notification.header' => 'التنبيهات',
			'settings.notification.enable.title' => 'التنبيه اليومي',
			'settings.notification.enable.subtitle' => 'بيفكرك تسجل مصاريف اليوم',
			'settings.notification.schedule.title' => 'موعد التنبيه',
			'settings.notification.schedule.subtitle' => 'حدد الوقت والأيام',
			'settings.notification.schedule.not_set' => 'غير محدد',
			'settings.notification.days.every_day' => 'كل الأيام',
			'settings.notification.days.none' => 'مفيش أيام',
			'settings.notification.days.separator' => '، ',
			'settings.notification.days.note' => 'التنبيه بيشتغل في الأيام المختارة بس.',
			'settings.notification.days.sat' => 'سبت',
			'settings.notification.days.sun' => 'أحد',
			'settings.notification.days.mon' => 'اثن',
			'settings.notification.days.tue' => 'ثلا',
			'settings.notification.days.wed' => 'أرب',
			'settings.notification.days.thu' => 'خمي',
			'settings.notification.days.fri' => 'جمع',
			'settings.data.header' => 'بياناتك',
			'settings.data.backup.title' => 'نسخة احتياطية',
			'settings.data.backup.subtitle' => 'ملف على جهازك أو على Drive بتاعك',
			'settings.data.backup.description' => 'نسخة واحدة فيها كل الحركات والفئات.',
			'settings.data.backup.device.title' => 'حفظ على الجهاز',
			'settings.data.backup.device.subtitle' => 'ملف بيتحفظ في الموبايل',
			'settings.data.backup.drive.title' => 'حفظ على Google Drive',
			'settings.data.backup.drive.subtitle' => 'بيفتح اختيار الحساب',
			'settings.data.backup.last' => 'آخر نسخة',
			'settings.data.clear.title' => 'مسح كل البيانات',
			'settings.data.clear.subtitle' => 'بروح خلاص - مفيش رجوع',
			'settings.data.clear.confirm_title' => 'تمسح كل بياناتك؟',
			'settings.data.clear.confirm_description' => 'هتتمسح كل الحركات والفئات والإعدادات من الجهاز، ومش هتقدر ترجعها. لو عاوز احتفظ بيها، اعمل نسخة احتياطية الأول.',
			'settings.data.clear.confirm' => 'امسح كل حاجة',
			'settings.data.clear.cancel' => 'إلغاء',
			'settings.about.header' => 'عن التطبيق',
			'settings.about.title' => 'عن صُرّة',
			'settings.about.name' => 'صُرّة',
			'settings.about.tagline' => 'كل جنيه في مكانه',
			'settings.about.version' => ({required Object version}) => 'الإصدار ${version} · من غير إنترنت',
			'settings.about.description' => 'صُرّة بيلمّ مصاريفك في مكان واحد: سجّل كل حركة، قسّمها على الفئات، وشوف تقريرك آخر الشهر. مفيش أكونت ومفيش تسجيل دخول، وكل حاجة بتفضل على جهازك.',
			'settings.about.offline_note' => 'مفيش أكونت ومفيش تسجيل دخول، كل حاجة على الجهاز.',
			'settings.about.made_by' => ({required Object version}) => 'صُنع بواسطة Hany Hagar · الإصدار ${version}',
			'settings.about.share_header' => 'شارك وقيّم',
			'settings.about.rate.title' => 'قيّم صُرّة على Google Play',
			'settings.about.rate.subtitle' => 'لو عجبك التطبيق، التقييم بيساعدنا',
			'settings.about.share.title' => 'شارك التطبيق',
			'settings.about.share.subtitle' => 'ابعت اللينك لأصحابك',
			'settings.about.legal_header' => 'قانوني',
			'settings.about.privacy.title' => 'سياسة الخصوصية',
			'settings.about.privacy.subtitle' => 'إيه اللي بنحتفظ بيه وإزاي',
			'settings.about.terms.title' => 'شروط الاستخدام',
			'settings.about.terms.subtitle' => 'قواعد استخدام التطبيق',
			'setup.customize.title' => 'تخصيص',
			'setup.customize.description' => 'اللغة، والسمة، والعملة والقفل. يمكنك تغييرها لاحقاً.',
			'setup.categories.title' => 'الفئات',
			'setup.categories.description' => 'اضغط على الفئة لتظهر أو تختفي.',
			'setup.categories.add' => 'إضافة فئة جديدة',
			'setup.notification.title' => 'التنبيه اليومي',
			'setup.notification.description' => 'اختر الوقت والأيام، وتقدر تغيّره بعدين.',
			'setup.notification.enable.title' => 'التذكير اليومي',
			'setup.notification.enable.subtitle' => 'يذكّرك تسجّل مصاريف اليوم',
			'setup.notification.time.title' => 'وقت',
			'setup.notification.days.title' => 'الأيام',
			'setup.notification.days.names.0' => 'سبت',
			'setup.notification.days.names.1' => 'أحد',
			'setup.notification.days.names.2' => 'اثنين',
			'setup.notification.days.names.3' => 'ثلاثاء',
			'setup.notification.days.names.4' => 'أربعاء',
			'setup.notification.days.names.5' => 'خميس',
			'setup.notification.days.names.6' => 'جمعة',
			'setup.balance.title' => 'رصيدك الحالي',
			'setup.balance.description' => 'اكتب معاك كام دلوقتي، وقدر تسيبه فاضي ويبقى صفر.',
			'setup.balance.hint' => '0',
			'splash.tagline' => 'كل جنيه في مكانه',
			'transactions.title' => 'الحركات',
			'transactions.manage.newTransaction' => 'حركة جديدة',
			'transactions.manage.editTransaction' => 'تعديل الحركة',
			'transactions.manage.expense' => 'مصروف',
			'transactions.manage.income' => 'دخل',
			'transactions.manage.amount' => 'المبلغ',
			'transactions.manage.category' => 'الفئة',
			'transactions.manage.date' => 'التاريخ',
			'transactions.manage.today' => 'اليوم',
			'transactions.manage.note' => 'ملاحظة',
			'transactions.manage.optional' => 'اختياري',
			'transactions.manage.noteHint' => 'أضف ملاحظة (اختياري)',
			'transactions.manage.save' => 'حفظ',
			'transactions.manage.amountRequired' => 'أدخل مبلغًا أكبر من صفر',
			'transactions.manage.categoryRequired' => 'اختر فئة',
			_ => null,
		};
	}
}
