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
	@override late final _Translations$layout$ar layout = _Translations$layout$ar._(_root);
	@override late final _Translations$on_boarding$ar on_boarding = _Translations$on_boarding$ar._(_root);
	@override late final _Translations$settings$ar settings = _Translations$settings$ar._(_root);
	@override late final _Translations$setup$ar setup = _Translations$setup$ar._(_root);
	@override late final _Translations$splash$ar splash = _Translations$splash$ar._(_root);
}

// Path: categories
class _Translations$categories$ar implements Translations$categories$en {
	_Translations$categories$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override Map<String, String> get categories => {
		'home': 'بيت',
		'food': 'طعام',
		'health': 'صحة',
		'bills': 'فواتير',
		'shopping': 'تسوق',
		'education': 'تعليم',
		'transport': 'مواصلات',
		'entertainment': 'ترفيه',
	};
	@override late final _Translations$categories$iconSections$ar iconSections = _Translations$categories$iconSections$ar._(_root);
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
	@override late final _Translations$core$timePicker$ar timePicker = _Translations$core$timePicker$ar._(_root);
}

// Path: failure
class _Translations$failure$ar implements Translations$failure$en {
	_Translations$failure$ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$failure$drift$ar drift = _Translations$failure$drift$ar._(_root);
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
	@override String get language => 'لغة التطبيق';
	@override String get language_sub => 'عربي مصري · الاتجاه من اليمين';
	@override String get theme => 'الوضع';
	@override String get theme_sub => 'فاتح · غامق · حسب النظام';
	@override String get theme_light => 'فاتح';
	@override String get theme_dark => 'غامق';
	@override String get theme_system => 'النظام';
	@override String get currency => 'العملة';
	@override String get app_lock => 'قفل التطبيق';
	@override String get block_screenshot => 'منع لقطة الشاشة';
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

/// The flat map containing all translations for locale <ar>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsAr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'categories.categories.home' => 'بيت',
			'categories.categories.food' => 'طعام',
			'categories.categories.health' => 'صحة',
			'categories.categories.bills' => 'فواتير',
			'categories.categories.shopping' => 'تسوق',
			'categories.categories.education' => 'تعليم',
			'categories.categories.transport' => 'مواصلات',
			'categories.categories.entertainment' => 'ترفيه',
			'categories.iconSections.home' => 'بيت',
			'categories.iconSections.income' => 'دخل',
			'categories.iconSections.shopping' => 'تسوق',
			'categories.iconSections.transport' => 'مواصلات',
			'categories.iconSections.foodDrink' => 'طعام وشراب',
			'categories.iconSections.healthFitness' => 'صحة ولياقة',
			'categories.iconSections.billsServices' => 'فواتير وخدمات',
			'categories.iconSections.entertainmentLearning' => 'ترفيه وتعلّم',
			'core.brand' => 'صُرَّة',
			'core.skip' => 'تخطي',
			'core.next' => 'التالي',
			'core.getStarted' => 'ابدأ',
			'core.timePicker.title' => 'اختر الوقت',
			'core.timePicker.confirm' => 'تم',
			'core.timePicker.cancel' => 'إلغاء',
			'core.timePicker.hour' => 'الساعة',
			'core.timePicker.minute' => 'الدقيقة',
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
			'settings.language' => 'لغة التطبيق',
			'settings.language_sub' => 'عربي مصري · الاتجاه من اليمين',
			'settings.theme' => 'الوضع',
			'settings.theme_sub' => 'فاتح · غامق · حسب النظام',
			'settings.theme_light' => 'فاتح',
			'settings.theme_dark' => 'غامق',
			'settings.theme_system' => 'النظام',
			'settings.currency' => 'العملة',
			'settings.app_lock' => 'قفل التطبيق',
			'settings.block_screenshot' => 'منع لقطة الشاشة',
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
			_ => null,
		};
	}
}
