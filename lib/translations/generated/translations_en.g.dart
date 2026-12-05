///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'translations.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$categories$en categories = Translations$categories$en._(_root);
	late final Translations$on_boarding$en on_boarding = Translations$on_boarding$en._(_root);
	late final Translations$splash$en splash = Translations$splash$en._(_root);
}

// Path: categories
class Translations$categories$en {
	Translations$categories$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$categories$iconSections$en iconSections = Translations$categories$iconSections$en._(_root);
}

// Path: on_boarding
class Translations$on_boarding$en {
	Translations$on_boarding$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Skip'
	String get skip => 'Skip';

	/// en: 'Next'
	String get next => 'Next';

	/// en: 'Get started'
	String get getStarted => 'Get started';

	late final Translations$on_boarding$welcome$en welcome = Translations$on_boarding$welcome$en._(_root);
	late final Translations$on_boarding$offline$en offline = Translations$on_boarding$offline$en._(_root);
	late final Translations$on_boarding$reports$en reports = Translations$on_boarding$reports$en._(_root);
}

// Path: splash
class Translations$splash$en {
	Translations$splash$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Every pound in its place'
	String get tagline => 'Every pound in its place';
}

// Path: categories.iconSections
class Translations$categories$iconSections$en {
	Translations$categories$iconSections$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Food & Drink'
	String get foodDrink => 'Food & Drink';

	/// en: 'Transport'
	String get transport => 'Transport';

	/// en: 'Shopping'
	String get shopping => 'Shopping';

	/// en: 'Bills & Services'
	String get billsServices => 'Bills & Services';

	/// en: 'Health & Fitness'
	String get healthFitness => 'Health & Fitness';

	/// en: 'Entertainment & Learning'
	String get entertainmentLearning => 'Entertainment & Learning';

	/// en: 'Home'
	String get home => 'Home';

	/// en: 'Income'
	String get income => 'Income';
}

// Path: on_boarding.welcome
class Translations$on_boarding$welcome$en {
	Translations$on_boarding$welcome$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Welcome to Surrah'
	String get title => 'Welcome to Surrah';

	/// en: 'Log your spending and income in seconds, and see where your money goes.'
	String get description => 'Log your spending and income in seconds, and see where your money goes.';
}

// Path: on_boarding.offline
class Translations$on_boarding$offline$en {
	Translations$on_boarding$offline$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Everything stays on your device'
	String get title => 'Everything stays on your device';

	/// en: 'No sign-in, no account, no server. Your data is yours alone, and the app works fully offline.'
	String get description => 'No sign-in, no account, no server. Your data is yours alone, and the app works fully offline.';

	/// en: 'Delete the app and your data goes with it'
	String get note => 'Delete the app and your data goes with it';
}

// Path: on_boarding.reports
class Translations$on_boarding$reports$en {
	Translations$on_boarding$reports$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'See where your money goes'
	String get title => 'See where your money goes';

	/// en: 'Reports by day, week and month, with every category's share of what you spent.'
	String get description => 'Reports by day, week and month, with every category\'s share of what you spent.';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'categories.iconSections.foodDrink' => 'Food & Drink',
			'categories.iconSections.transport' => 'Transport',
			'categories.iconSections.shopping' => 'Shopping',
			'categories.iconSections.billsServices' => 'Bills & Services',
			'categories.iconSections.healthFitness' => 'Health & Fitness',
			'categories.iconSections.entertainmentLearning' => 'Entertainment & Learning',
			'categories.iconSections.home' => 'Home',
			'categories.iconSections.income' => 'Income',
			'on_boarding.skip' => 'Skip',
			'on_boarding.next' => 'Next',
			'on_boarding.getStarted' => 'Get started',
			'on_boarding.welcome.title' => 'Welcome to Surrah',
			'on_boarding.welcome.description' => 'Log your spending and income in seconds, and see where your money goes.',
			'on_boarding.offline.title' => 'Everything stays on your device',
			'on_boarding.offline.description' => 'No sign-in, no account, no server. Your data is yours alone, and the app works fully offline.',
			'on_boarding.offline.note' => 'Delete the app and your data goes with it',
			'on_boarding.reports.title' => 'See where your money goes',
			'on_boarding.reports.description' => 'Reports by day, week and month, with every category\'s share of what you spent.',
			'splash.tagline' => 'Every pound in its place',
			_ => null,
		};
	}
}
