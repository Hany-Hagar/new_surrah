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
	late final Translations$core$en core = Translations$core$en._(_root);
	late final Translations$failure$en failure = Translations$failure$en._(_root);
	late final Translations$layout$en layout = Translations$layout$en._(_root);
	late final Translations$on_boarding$en on_boarding = Translations$on_boarding$en._(_root);
	late final Translations$settings$en settings = Translations$settings$en._(_root);
	late final Translations$setup$en setup = Translations$setup$en._(_root);
	late final Translations$splash$en splash = Translations$splash$en._(_root);
}

// Path: categories
class Translations$categories$en {
	Translations$categories$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	Map<String, String> get categories => {
		'home': 'Home',
		'food': 'Food',
		'bills': 'Bills',
		'health': 'Health',
		'shopping': 'Shopping',
		'education': 'Education',
		'transport': 'Transport',
		'entertainment': 'Entertainment',
	};
	late final Translations$categories$iconSections$en iconSections = Translations$categories$iconSections$en._(_root);
}

// Path: core
class Translations$core$en {
	Translations$core$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Surrah'
	String get brand => 'Surrah';

	/// en: 'Skip'
	String get skip => 'Skip';

	/// en: 'Next'
	String get next => 'Next';

	/// en: 'Get started'
	String get getStarted => 'Get started';

	late final Translations$core$timePicker$en timePicker = Translations$core$timePicker$en._(_root);
}

// Path: failure
class Translations$failure$en {
	Translations$failure$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$failure$drift$en drift = Translations$failure$drift$en._(_root);
}

// Path: layout
class Translations$layout$en {
	Translations$layout$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Home'
	String get home => 'Home';

	/// en: 'Categories'
	String get categories => 'Categories';

	/// en: 'Transactions'
	String get transactions => 'Transactions';

	/// en: 'Reports'
	String get reports => 'Reports';

	/// en: 'Settings'
	String get settings => 'Settings';
}

// Path: on_boarding
class Translations$on_boarding$en {
	Translations$on_boarding$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$on_boarding$welcome$en welcome = Translations$on_boarding$welcome$en._(_root);
	late final Translations$on_boarding$offline$en offline = Translations$on_boarding$offline$en._(_root);
	late final Translations$on_boarding$reports$en reports = Translations$on_boarding$reports$en._(_root);
}

// Path: settings
class Translations$settings$en {
	Translations$settings$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'App language'
	String get language => 'App language';

	/// en: 'Egyptian Arabic · right-to-left'
	String get language_sub => 'Egyptian Arabic · right-to-left';

	/// en: 'Theme'
	String get theme => 'Theme';

	/// en: 'Light · Dark · System'
	String get theme_sub => 'Light · Dark · System';

	/// en: 'Light'
	String get theme_light => 'Light';

	/// en: 'Dark'
	String get theme_dark => 'Dark';

	/// en: 'System'
	String get theme_system => 'System';

	/// en: 'Currency'
	String get currency => 'Currency';

	/// en: 'App lock'
	String get app_lock => 'App lock';

	/// en: 'Block screenshots'
	String get block_screenshot => 'Block screenshots';
}

// Path: setup
class Translations$setup$en {
	Translations$setup$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$setup$customize$en customize = Translations$setup$customize$en._(_root);
	late final Translations$setup$categories$en categories = Translations$setup$categories$en._(_root);
	late final Translations$setup$notification$en notification = Translations$setup$notification$en._(_root);
	late final Translations$setup$balance$en balance = Translations$setup$balance$en._(_root);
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

	/// en: 'Home'
	String get home => 'Home';

	/// en: 'Income'
	String get income => 'Income';

	/// en: 'Shopping'
	String get shopping => 'Shopping';

	/// en: 'Transport'
	String get transport => 'Transport';

	/// en: 'Food & Drink'
	String get foodDrink => 'Food & Drink';

	/// en: 'Health & Fitness'
	String get healthFitness => 'Health & Fitness';

	/// en: 'Bills & Services'
	String get billsServices => 'Bills & Services';

	/// en: 'Entertainment & Learning'
	String get entertainmentLearning => 'Entertainment & Learning';
}

// Path: core.timePicker
class Translations$core$timePicker$en {
	Translations$core$timePicker$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Select time'
	String get title => 'Select time';

	/// en: 'OK'
	String get confirm => 'OK';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Hour'
	String get hour => 'Hour';

	/// en: 'Minute'
	String get minute => 'Minute';
}

// Path: failure.drift
class Translations$failure$drift$en {
	Translations$failure$drift$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'This data already exists'
	String get unique => 'This data already exists';

	/// en: 'This data is linked to other records'
	String get foreignKey => 'This data is linked to other records';

	/// en: 'Please fill in all required fields'
	String get notNull => 'Please fill in all required fields';

	/// en: 'The entered value is not valid'
	String get check => 'The entered value is not valid';

	/// en: 'The operation was rejected by database rules'
	String get trigger => 'The operation was rejected by database rules';

	/// en: 'The entered data violates database rules'
	String get constraint => 'The entered data violates database rules';

	/// en: 'The database is busy, please try again'
	String get locked => 'The database is busy, please try again';

	/// en: 'The operation was stopped before it finished'
	String get interrupted => 'The operation was stopped before it finished';

	/// en: 'The database connection has been closed'
	String get closed => 'The database connection has been closed';

	/// en: 'The operation took longer than expected'
	String get timeout => 'The operation took longer than expected';

	/// en: 'Failed to save data, the database is read-only'
	String get readOnly => 'Failed to save data, the database is read-only';

	/// en: 'Storage is full'
	String get diskFull => 'Storage is full';

	/// en: 'The database file is corrupted'
	String get corrupted => 'The database file is corrupted';

	/// en: 'The file is not a valid database'
	String get notDatabase => 'The file is not a valid database';

	/// en: 'Failed to connect to the database'
	String get cannotOpen => 'Failed to connect to the database';

	/// en: 'You don't have permission to access the data'
	String get permission => 'You don\'t have permission to access the data';

	/// en: 'An error occurred while reading or writing data'
	String get io => 'An error occurred while reading or writing data';

	/// en: 'Not enough memory to complete the operation'
	String get outOfMemory => 'Not enough memory to complete the operation';

	/// en: 'The database structure is incomplete, please update the app'
	String get missingSchema => 'The database structure is incomplete, please update the app';

	/// en: 'Failed to execute the query'
	String get syntax => 'Failed to execute the query';

	/// en: 'Failed to execute the query'
	String get query => 'Failed to execute the query';

	/// en: 'Data not found'
	String get notFound => 'Data not found';

	/// en: 'The entered data is not valid'
	String get invalidData => 'The entered data is not valid';

	/// en: 'Failed to roll back the operation'
	String get rollback => 'Failed to roll back the operation';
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

// Path: setup.customize
class Translations$setup$customize$en {
	Translations$setup$customize$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Customize'
	String get title => 'Customize';

	/// en: 'Language, theme, currency and lock. You can change them later.'
	String get description => 'Language, theme, currency and lock. You can change them later.';
}

// Path: setup.categories
class Translations$setup$categories$en {
	Translations$setup$categories$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Categories'
	String get title => 'Categories';

	/// en: 'Tap a category to show or hide it.'
	String get description => 'Tap a category to show or hide it.';

	/// en: 'Add new category'
	String get add => 'Add new category';
}

// Path: setup.notification
class Translations$setup$notification$en {
	Translations$setup$notification$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Daily reminder'
	String get title => 'Daily reminder';

	/// en: 'Pick the time and days. You can change it later.'
	String get description => 'Pick the time and days. You can change it later.';

	late final Translations$setup$notification$enable$en enable = Translations$setup$notification$enable$en._(_root);
	late final Translations$setup$notification$time$en time = Translations$setup$notification$time$en._(_root);
	late final Translations$setup$notification$days$en days = Translations$setup$notification$days$en._(_root);
}

// Path: setup.balance
class Translations$setup$balance$en {
	Translations$setup$balance$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Current balance'
	String get title => 'Current balance';

	/// en: 'Enter how much you have now, or leave it empty to start at zero.'
	String get description => 'Enter how much you have now, or leave it empty to start at zero.';

	/// en: '0'
	String get hint => '0';
}

// Path: setup.notification.enable
class Translations$setup$notification$enable$en {
	Translations$setup$notification$enable$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Daily reminder'
	String get title => 'Daily reminder';

	/// en: 'Reminds you to log today's expenses'
	String get subtitle => 'Reminds you to log today\'s expenses';
}

// Path: setup.notification.time
class Translations$setup$notification$time$en {
	Translations$setup$notification$time$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Time'
	String get title => 'Time';
}

// Path: setup.notification.days
class Translations$setup$notification$days$en {
	Translations$setup$notification$days$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Days'
	String get title => 'Days';

	List<String> get names => [
		'Sat',
		'Sun',
		'Mon',
		'Tue',
		'Wed',
		'Thu',
		'Fri',
	];
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'categories.categories.home' => 'Home',
			'categories.categories.food' => 'Food',
			'categories.categories.bills' => 'Bills',
			'categories.categories.health' => 'Health',
			'categories.categories.shopping' => 'Shopping',
			'categories.categories.education' => 'Education',
			'categories.categories.transport' => 'Transport',
			'categories.categories.entertainment' => 'Entertainment',
			'categories.iconSections.home' => 'Home',
			'categories.iconSections.income' => 'Income',
			'categories.iconSections.shopping' => 'Shopping',
			'categories.iconSections.transport' => 'Transport',
			'categories.iconSections.foodDrink' => 'Food & Drink',
			'categories.iconSections.healthFitness' => 'Health & Fitness',
			'categories.iconSections.billsServices' => 'Bills & Services',
			'categories.iconSections.entertainmentLearning' => 'Entertainment & Learning',
			'core.brand' => 'Surrah',
			'core.skip' => 'Skip',
			'core.next' => 'Next',
			'core.getStarted' => 'Get started',
			'core.timePicker.title' => 'Select time',
			'core.timePicker.confirm' => 'OK',
			'core.timePicker.cancel' => 'Cancel',
			'core.timePicker.hour' => 'Hour',
			'core.timePicker.minute' => 'Minute',
			'failure.drift.unique' => 'This data already exists',
			'failure.drift.foreignKey' => 'This data is linked to other records',
			'failure.drift.notNull' => 'Please fill in all required fields',
			'failure.drift.check' => 'The entered value is not valid',
			'failure.drift.trigger' => 'The operation was rejected by database rules',
			'failure.drift.constraint' => 'The entered data violates database rules',
			'failure.drift.locked' => 'The database is busy, please try again',
			'failure.drift.interrupted' => 'The operation was stopped before it finished',
			'failure.drift.closed' => 'The database connection has been closed',
			'failure.drift.timeout' => 'The operation took longer than expected',
			'failure.drift.readOnly' => 'Failed to save data, the database is read-only',
			'failure.drift.diskFull' => 'Storage is full',
			'failure.drift.corrupted' => 'The database file is corrupted',
			'failure.drift.notDatabase' => 'The file is not a valid database',
			'failure.drift.cannotOpen' => 'Failed to connect to the database',
			'failure.drift.permission' => 'You don\'t have permission to access the data',
			'failure.drift.io' => 'An error occurred while reading or writing data',
			'failure.drift.outOfMemory' => 'Not enough memory to complete the operation',
			'failure.drift.missingSchema' => 'The database structure is incomplete, please update the app',
			'failure.drift.syntax' => 'Failed to execute the query',
			'failure.drift.query' => 'Failed to execute the query',
			'failure.drift.notFound' => 'Data not found',
			'failure.drift.invalidData' => 'The entered data is not valid',
			'failure.drift.rollback' => 'Failed to roll back the operation',
			'layout.home' => 'Home',
			'layout.categories' => 'Categories',
			'layout.transactions' => 'Transactions',
			'layout.reports' => 'Reports',
			'layout.settings' => 'Settings',
			'on_boarding.welcome.title' => 'Welcome to Surrah',
			'on_boarding.welcome.description' => 'Log your spending and income in seconds, and see where your money goes.',
			'on_boarding.offline.title' => 'Everything stays on your device',
			'on_boarding.offline.description' => 'No sign-in, no account, no server. Your data is yours alone, and the app works fully offline.',
			'on_boarding.offline.note' => 'Delete the app and your data goes with it',
			'on_boarding.reports.title' => 'See where your money goes',
			'on_boarding.reports.description' => 'Reports by day, week and month, with every category\'s share of what you spent.',
			'settings.language' => 'App language',
			'settings.language_sub' => 'Egyptian Arabic · right-to-left',
			'settings.theme' => 'Theme',
			'settings.theme_sub' => 'Light · Dark · System',
			'settings.theme_light' => 'Light',
			'settings.theme_dark' => 'Dark',
			'settings.theme_system' => 'System',
			'settings.currency' => 'Currency',
			'settings.app_lock' => 'App lock',
			'settings.block_screenshot' => 'Block screenshots',
			'setup.customize.title' => 'Customize',
			'setup.customize.description' => 'Language, theme, currency and lock. You can change them later.',
			'setup.categories.title' => 'Categories',
			'setup.categories.description' => 'Tap a category to show or hide it.',
			'setup.categories.add' => 'Add new category',
			'setup.notification.title' => 'Daily reminder',
			'setup.notification.description' => 'Pick the time and days. You can change it later.',
			'setup.notification.enable.title' => 'Daily reminder',
			'setup.notification.enable.subtitle' => 'Reminds you to log today\'s expenses',
			'setup.notification.time.title' => 'Time',
			'setup.notification.days.title' => 'Days',
			'setup.notification.days.names.0' => 'Sat',
			'setup.notification.days.names.1' => 'Sun',
			'setup.notification.days.names.2' => 'Mon',
			'setup.notification.days.names.3' => 'Tue',
			'setup.notification.days.names.4' => 'Wed',
			'setup.notification.days.names.5' => 'Thu',
			'setup.notification.days.names.6' => 'Fri',
			'setup.balance.title' => 'Current balance',
			'setup.balance.description' => 'Enter how much you have now, or leave it empty to start at zero.',
			'setup.balance.hint' => '0',
			'splash.tagline' => 'Every pound in its place',
			_ => null,
		};
	}
}
