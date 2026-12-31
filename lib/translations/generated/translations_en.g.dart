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
	late final Translations$home$en home = Translations$home$en._(_root);
	late final Translations$layout$en layout = Translations$layout$en._(_root);
	late final Translations$on_boarding$en on_boarding = Translations$on_boarding$en._(_root);
	late final Translations$settings$en settings = Translations$settings$en._(_root);
	late final Translations$setup$en setup = Translations$setup$en._(_root);
	late final Translations$splash$en splash = Translations$splash$en._(_root);
	late final Translations$transactions$en transactions = Translations$transactions$en._(_root);
}

// Path: categories
class Translations$categories$en {
	Translations$categories$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$categories$iconSections$en iconSections = Translations$categories$iconSections$en._(_root);
	late final Translations$categories$manageCategory$en manageCategory = Translations$categories$manageCategory$en._(_root);
	Map<String, String> get categories => {
		'home': 'Home',
		'food': 'Food',
		'gift': 'Gifts',
		'bills': 'Bills',
		'health': 'Health',
		'salary': 'Salary',
		'shopping': 'Shopping',
		'business': 'Business',
		'transport': 'Transport',
		'entertainment': 'Entertainment',
	};

	/// en: 'Categories'
	String get title => 'Categories';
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

	/// en: 'Get Started'
	String get getStarted => 'Get Started';

	/// en: '0'
	String get amountHint => '0';

	late final Translations$core$date$en date = Translations$core$date$en._(_root);
	late final Translations$core$timePicker$en timePicker = Translations$core$timePicker$en._(_root);
}

// Path: failure
class Translations$failure$en {
	Translations$failure$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$failure$drift$en drift = Translations$failure$drift$en._(_root);
}

// Path: home
class Translations$home$en {
	Translations$home$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Surrah'
	String get appName => 'Surrah';

	late final Translations$home$balance$en balance = Translations$home$balance$en._(_root);
	late final Translations$home$totals$en totals = Translations$home$totals$en._(_root);
	late final Translations$home$actions$en actions = Translations$home$actions$en._(_root);
	late final Translations$home$recent$en recent = Translations$home$recent$en._(_root);

	/// en: 'Everything saved on your device — works offline'
	String get offlineNote => 'Everything saved on your device — works offline';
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

	/// en: 'Settings'
	String get title => 'Settings';

	late final Translations$settings$theme$en theme = Translations$settings$theme$en._(_root);
	late final Translations$settings$language$en language = Translations$settings$language$en._(_root);
	late final Translations$settings$currency$en currency = Translations$settings$currency$en._(_root);
	late final Translations$settings$privacy$en privacy = Translations$settings$privacy$en._(_root);
	late final Translations$settings$notification$en notification = Translations$settings$notification$en._(_root);
	late final Translations$settings$data$en data = Translations$settings$data$en._(_root);
	late final Translations$settings$about$en about = Translations$settings$about$en._(_root);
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

// Path: transactions
class Translations$transactions$en {
	Translations$transactions$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Transactions'
	String get title => 'Transactions';

	late final Translations$transactions$manage$en manage = Translations$transactions$manage$en._(_root);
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

// Path: categories.manageCategory
class Translations$categories$manageCategory$en {
	Translations$categories$manageCategory$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Name'
	String get name => 'Name';

	/// en: 'Type'
	String get type => 'Type';

	/// en: 'Icon'
	String get icon => 'Icon';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Color'
	String get color => 'Color';

	/// en: 'Income'
	String get income => 'Income';

	/// en: 'Update'
	String get update => 'Update';

	/// en: 'Expense'
	String get expense => 'Expense';

	/// en: 'New category'
	String get newTitle => 'New category';

	/// en: 'Edit category'
	String get editTitle => 'Edit category';

	/// en: 'Enter category name'
	String get nameHint => 'Enter category name';

	/// en: 'Category saved successfully'
	String get saved => 'Category saved successfully';

	/// en: 'Name it and pick its icon and color'
	String get subtitle => 'Name it and pick its icon and color';

	/// en: 'This is how it'll appear in categories'
	String get previewHint => 'This is how it\'ll appear in categories';
}

// Path: core.date
class Translations$core$date$en {
	Translations$core$date$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Yesterday'
	String get yesterday => 'Yesterday';
}

// Path: core.timePicker
class Translations$core$timePicker$en {
	Translations$core$timePicker$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Hour'
	String get hour => 'Hour';

	/// en: 'Done'
	String get confirm => 'Done';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Minute'
	String get minute => 'Minute';

	/// en: 'Choose Time'
	String get title => 'Choose Time';

	/// en: 'Repeat Days'
	String get repeatDays => 'Repeat Days';

	/// en: 'Reminder Time'
	String get reminder => 'Reminder Time';

	/// en: 'Tap to change reminder time'
	String get reminderSubtitle => 'Tap to change reminder time';

	/// en: 'Choose when you want to receive reminders'
	String get repeatDaysSubtitle => 'Choose when you want to receive reminders';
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

// Path: home.balance
class Translations$home$balance$en {
	Translations$home$balance$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Current balance'
	String get currentBalance => 'Current balance';

	/// en: 'from last month'
	String get vsLastMonth => 'from last month';
}

// Path: home.totals
class Translations$home$totals$en {
	Translations$home$totals$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Income'
	String get income => 'Income';

	/// en: 'Expenses'
	String get expense => 'Expenses';
}

// Path: home.actions
class Translations$home$actions$en {
	Translations$home$actions$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Expense'
	String get addExpense => 'Expense';

	/// en: 'Income'
	String get addIncome => 'Income';
}

// Path: home.recent
class Translations$home$recent$en {
	Translations$home$recent$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Recent'
	String get title => 'Recent';

	/// en: 'All'
	String get viewAll => 'All';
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

// Path: settings.theme
class Translations$settings$theme$en {
	Translations$settings$theme$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Appearance'
	String get header => 'Appearance';

	/// en: 'Theme'
	String get title => 'Theme';

	/// en: 'Light · Dark · System'
	String get subtitle => 'Light · Dark · System';

	/// en: 'Light'
	String get light => 'Light';

	/// en: 'Dark'
	String get dark => 'Dark';

	/// en: 'System'
	String get system => 'System';
}

// Path: settings.language
class Translations$settings$language$en {
	Translations$settings$language$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Language'
	String get header => 'Language';

	/// en: 'App language'
	String get title => 'App language';

	/// en: 'Egyptian Arabic · right-to-left'
	String get subtitle => 'Egyptian Arabic · right-to-left';
}

// Path: settings.currency
class Translations$settings$currency$en {
	Translations$settings$currency$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Currency'
	String get header => 'Currency';

	/// en: 'Currency'
	String get title => 'Currency';
}

// Path: settings.privacy
class Translations$settings$privacy$en {
	Translations$settings$privacy$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Privacy'
	String get header => 'Privacy';

	late final Translations$settings$privacy$app_lock$en app_lock = Translations$settings$privacy$app_lock$en._(_root);
	late final Translations$settings$privacy$screenshot$en screenshot = Translations$settings$privacy$screenshot$en._(_root);
}

// Path: settings.notification
class Translations$settings$notification$en {
	Translations$settings$notification$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Notifications'
	String get header => 'Notifications';

	late final Translations$settings$notification$enable$en enable = Translations$settings$notification$enable$en._(_root);
	late final Translations$settings$notification$schedule$en schedule = Translations$settings$notification$schedule$en._(_root);
	late final Translations$settings$notification$days$en days = Translations$settings$notification$days$en._(_root);
}

// Path: settings.data
class Translations$settings$data$en {
	Translations$settings$data$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your data'
	String get header => 'Your data';

	late final Translations$settings$data$backup$en backup = Translations$settings$data$backup$en._(_root);
	late final Translations$settings$data$clear$en clear = Translations$settings$data$clear$en._(_root);
}

// Path: settings.about
class Translations$settings$about$en {
	Translations$settings$about$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'About'
	String get header => 'About';

	/// en: 'About Surrah'
	String get title => 'About Surrah';

	/// en: 'Surrah'
	String get name => 'Surrah';

	/// en: 'Every pound in its place'
	String get tagline => 'Every pound in its place';

	/// en: 'Version $version · works offline'
	String version({required Object version}) => 'Version ${version} · works offline';

	/// en: 'Surrah keeps your spending in one place: log every transaction, sort it into categories, and see your report at the end of the month. No account, no sign-in, and everything stays on your device.'
	String get description => 'Surrah keeps your spending in one place: log every transaction, sort it into categories, and see your report at the end of the month. No account, no sign-in, and everything stays on your device.';

	/// en: 'No account, no sign-in. Everything stays on your device.'
	String get offline_note => 'No account, no sign-in. Everything stays on your device.';

	/// en: 'Made by Hany Hagar · Version $version'
	String made_by({required Object version}) => 'Made by Hany Hagar · Version ${version}';

	/// en: 'Share and rate'
	String get share_header => 'Share and rate';

	late final Translations$settings$about$rate$en rate = Translations$settings$about$rate$en._(_root);
	late final Translations$settings$about$share$en share = Translations$settings$about$share$en._(_root);

	/// en: 'Legal'
	String get legal_header => 'Legal';

	late final Translations$settings$about$privacy$en privacy = Translations$settings$about$privacy$en._(_root);
	late final Translations$settings$about$terms$en terms = Translations$settings$about$terms$en._(_root);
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

// Path: transactions.manage
class Translations$transactions$manage$en {
	Translations$transactions$manage$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'New transaction'
	String get newTransaction => 'New transaction';

	/// en: 'Edit transaction'
	String get editTransaction => 'Edit transaction';

	/// en: 'Expense'
	String get expense => 'Expense';

	/// en: 'Income'
	String get income => 'Income';

	/// en: 'Amount'
	String get amount => 'Amount';

	/// en: 'Category'
	String get category => 'Category';

	/// en: 'Date'
	String get date => 'Date';

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Note'
	String get note => 'Note';

	/// en: 'Optional'
	String get optional => 'Optional';

	/// en: 'Add a note (optional)'
	String get noteHint => 'Add a note (optional)';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Enter an amount greater than zero'
	String get amountRequired => 'Enter an amount greater than zero';

	/// en: 'Choose a category'
	String get categoryRequired => 'Choose a category';
}

// Path: settings.privacy.app_lock
class Translations$settings$privacy$app_lock$en {
	Translations$settings$privacy$app_lock$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'App lock'
	String get title => 'App lock';

	/// en: 'Require biometrics or a passcode to open the app'
	String get subtitle => 'Require biometrics or a passcode to open the app';
}

// Path: settings.privacy.screenshot
class Translations$settings$privacy$screenshot$en {
	Translations$settings$privacy$screenshot$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Block screenshots'
	String get title => 'Block screenshots';

	/// en: 'Blocks screenshots and screen recording, and hides the app in recents'
	String get subtitle => 'Blocks screenshots and screen recording, and hides the app in recents';
}

// Path: settings.notification.enable
class Translations$settings$notification$enable$en {
	Translations$settings$notification$enable$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Daily reminder'
	String get title => 'Daily reminder';

	/// en: 'Reminds you to log today's expenses'
	String get subtitle => 'Reminds you to log today\'s expenses';
}

// Path: settings.notification.schedule
class Translations$settings$notification$schedule$en {
	Translations$settings$notification$schedule$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Reminder schedule'
	String get title => 'Reminder schedule';

	/// en: 'Set reminder time and days'
	String get subtitle => 'Set reminder time and days';

	/// en: 'Not set'
	String get not_set => 'Not set';
}

// Path: settings.notification.days
class Translations$settings$notification$days$en {
	Translations$settings$notification$days$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Every day'
	String get every_day => 'Every day';

	/// en: 'No days'
	String get none => 'No days';

	/// en: ', '
	String get separator => ', ';

	/// en: 'Reminders only run on selected days.'
	String get note => 'Reminders only run on selected days.';

	/// en: 'Sat'
	String get sat => 'Sat';

	/// en: 'Sun'
	String get sun => 'Sun';

	/// en: 'Mon'
	String get mon => 'Mon';

	/// en: 'Tue'
	String get tue => 'Tue';

	/// en: 'Wed'
	String get wed => 'Wed';

	/// en: 'Thu'
	String get thu => 'Thu';

	/// en: 'Fri'
	String get fri => 'Fri';
}

// Path: settings.data.backup
class Translations$settings$data$backup$en {
	Translations$settings$data$backup$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Backup'
	String get title => 'Backup';

	/// en: 'A file on your device or on your own Drive'
	String get subtitle => 'A file on your device or on your own Drive';

	/// en: 'One file with every transaction and category.'
	String get description => 'One file with every transaction and category.';

	late final Translations$settings$data$backup$device$en device = Translations$settings$data$backup$device$en._(_root);
	late final Translations$settings$data$backup$drive$en drive = Translations$settings$data$backup$drive$en._(_root);

	/// en: 'Last backup'
	String get last => 'Last backup';
}

// Path: settings.data.clear
class Translations$settings$data$clear$en {
	Translations$settings$data$clear$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Delete all data'
	String get title => 'Delete all data';

	/// en: 'Gone for good - no undo'
	String get subtitle => 'Gone for good - no undo';

	/// en: 'Delete all your data?'
	String get confirm_title => 'Delete all your data?';

	/// en: 'All transactions, categories and settings will be removed from this device and can't be recovered. Make a backup first if you want to keep them.'
	String get confirm_description => 'All transactions, categories and settings will be removed from this device and can\'t be recovered. Make a backup first if you want to keep them.';

	/// en: 'Delete everything'
	String get confirm => 'Delete everything';

	/// en: 'Cancel'
	String get cancel => 'Cancel';
}

// Path: settings.about.rate
class Translations$settings$about$rate$en {
	Translations$settings$about$rate$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Rate Surrah on Google Play'
	String get title => 'Rate Surrah on Google Play';

	/// en: 'A rating helps if you like the app'
	String get subtitle => 'A rating helps if you like the app';
}

// Path: settings.about.share
class Translations$settings$about$share$en {
	Translations$settings$about$share$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Share the app'
	String get title => 'Share the app';

	/// en: 'Send the link to your friends'
	String get subtitle => 'Send the link to your friends';
}

// Path: settings.about.privacy
class Translations$settings$about$privacy$en {
	Translations$settings$about$privacy$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Privacy policy'
	String get title => 'Privacy policy';

	/// en: 'What is kept and how'
	String get subtitle => 'What is kept and how';
}

// Path: settings.about.terms
class Translations$settings$about$terms$en {
	Translations$settings$about$terms$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Terms of use'
	String get title => 'Terms of use';

	/// en: 'Rules for using the app'
	String get subtitle => 'Rules for using the app';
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

// Path: settings.data.backup.device
class Translations$settings$data$backup$device$en {
	Translations$settings$data$backup$device$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Save on this device'
	String get title => 'Save on this device';

	/// en: 'A file saved on the phone'
	String get subtitle => 'A file saved on the phone';
}

// Path: settings.data.backup.drive
class Translations$settings$data$backup$drive$en {
	Translations$settings$data$backup$drive$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Save to Google Drive'
	String get title => 'Save to Google Drive';

	/// en: 'Opens the account picker'
	String get subtitle => 'Opens the account picker';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'categories.iconSections.home' => 'Home',
			'categories.iconSections.income' => 'Income',
			'categories.iconSections.shopping' => 'Shopping',
			'categories.iconSections.transport' => 'Transport',
			'categories.iconSections.foodDrink' => 'Food & Drink',
			'categories.iconSections.healthFitness' => 'Health & Fitness',
			'categories.iconSections.billsServices' => 'Bills & Services',
			'categories.iconSections.entertainmentLearning' => 'Entertainment & Learning',
			'categories.manageCategory.name' => 'Name',
			'categories.manageCategory.type' => 'Type',
			'categories.manageCategory.icon' => 'Icon',
			'categories.manageCategory.save' => 'Save',
			'categories.manageCategory.color' => 'Color',
			'categories.manageCategory.income' => 'Income',
			'categories.manageCategory.update' => 'Update',
			'categories.manageCategory.expense' => 'Expense',
			'categories.manageCategory.newTitle' => 'New category',
			'categories.manageCategory.editTitle' => 'Edit category',
			'categories.manageCategory.nameHint' => 'Enter category name',
			'categories.manageCategory.saved' => 'Category saved successfully',
			'categories.manageCategory.subtitle' => 'Name it and pick its icon and color',
			'categories.manageCategory.previewHint' => 'This is how it\'ll appear in categories',
			'categories.categories.home' => 'Home',
			'categories.categories.food' => 'Food',
			'categories.categories.gift' => 'Gifts',
			'categories.categories.bills' => 'Bills',
			'categories.categories.health' => 'Health',
			'categories.categories.salary' => 'Salary',
			'categories.categories.shopping' => 'Shopping',
			'categories.categories.business' => 'Business',
			'categories.categories.transport' => 'Transport',
			'categories.categories.entertainment' => 'Entertainment',
			'categories.title' => 'Categories',
			'core.brand' => 'Surrah',
			'core.skip' => 'Skip',
			'core.next' => 'Next',
			'core.getStarted' => 'Get Started',
			'core.amountHint' => '0',
			'core.date.today' => 'Today',
			'core.date.yesterday' => 'Yesterday',
			'core.timePicker.hour' => 'Hour',
			'core.timePicker.confirm' => 'Done',
			'core.timePicker.cancel' => 'Cancel',
			'core.timePicker.minute' => 'Minute',
			'core.timePicker.title' => 'Choose Time',
			'core.timePicker.repeatDays' => 'Repeat Days',
			'core.timePicker.reminder' => 'Reminder Time',
			'core.timePicker.reminderSubtitle' => 'Tap to change reminder time',
			'core.timePicker.repeatDaysSubtitle' => 'Choose when you want to receive reminders',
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
			'home.appName' => 'Surrah',
			'home.balance.currentBalance' => 'Current balance',
			'home.balance.vsLastMonth' => 'from last month',
			'home.totals.income' => 'Income',
			'home.totals.expense' => 'Expenses',
			'home.actions.addExpense' => 'Expense',
			'home.actions.addIncome' => 'Income',
			'home.recent.title' => 'Recent',
			'home.recent.viewAll' => 'All',
			'home.offlineNote' => 'Everything saved on your device — works offline',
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
			'settings.title' => 'Settings',
			'settings.theme.header' => 'Appearance',
			'settings.theme.title' => 'Theme',
			'settings.theme.subtitle' => 'Light · Dark · System',
			'settings.theme.light' => 'Light',
			'settings.theme.dark' => 'Dark',
			'settings.theme.system' => 'System',
			'settings.language.header' => 'Language',
			'settings.language.title' => 'App language',
			'settings.language.subtitle' => 'Egyptian Arabic · right-to-left',
			'settings.currency.header' => 'Currency',
			'settings.currency.title' => 'Currency',
			'settings.privacy.header' => 'Privacy',
			'settings.privacy.app_lock.title' => 'App lock',
			'settings.privacy.app_lock.subtitle' => 'Require biometrics or a passcode to open the app',
			'settings.privacy.screenshot.title' => 'Block screenshots',
			'settings.privacy.screenshot.subtitle' => 'Blocks screenshots and screen recording, and hides the app in recents',
			'settings.notification.header' => 'Notifications',
			'settings.notification.enable.title' => 'Daily reminder',
			'settings.notification.enable.subtitle' => 'Reminds you to log today\'s expenses',
			'settings.notification.schedule.title' => 'Reminder schedule',
			'settings.notification.schedule.subtitle' => 'Set reminder time and days',
			'settings.notification.schedule.not_set' => 'Not set',
			'settings.notification.days.every_day' => 'Every day',
			'settings.notification.days.none' => 'No days',
			'settings.notification.days.separator' => ', ',
			'settings.notification.days.note' => 'Reminders only run on selected days.',
			'settings.notification.days.sat' => 'Sat',
			'settings.notification.days.sun' => 'Sun',
			'settings.notification.days.mon' => 'Mon',
			'settings.notification.days.tue' => 'Tue',
			'settings.notification.days.wed' => 'Wed',
			'settings.notification.days.thu' => 'Thu',
			'settings.notification.days.fri' => 'Fri',
			'settings.data.header' => 'Your data',
			'settings.data.backup.title' => 'Backup',
			'settings.data.backup.subtitle' => 'A file on your device or on your own Drive',
			'settings.data.backup.description' => 'One file with every transaction and category.',
			'settings.data.backup.device.title' => 'Save on this device',
			'settings.data.backup.device.subtitle' => 'A file saved on the phone',
			'settings.data.backup.drive.title' => 'Save to Google Drive',
			'settings.data.backup.drive.subtitle' => 'Opens the account picker',
			'settings.data.backup.last' => 'Last backup',
			'settings.data.clear.title' => 'Delete all data',
			'settings.data.clear.subtitle' => 'Gone for good - no undo',
			'settings.data.clear.confirm_title' => 'Delete all your data?',
			'settings.data.clear.confirm_description' => 'All transactions, categories and settings will be removed from this device and can\'t be recovered. Make a backup first if you want to keep them.',
			'settings.data.clear.confirm' => 'Delete everything',
			'settings.data.clear.cancel' => 'Cancel',
			'settings.about.header' => 'About',
			'settings.about.title' => 'About Surrah',
			'settings.about.name' => 'Surrah',
			'settings.about.tagline' => 'Every pound in its place',
			'settings.about.version' => ({required Object version}) => 'Version ${version} · works offline',
			'settings.about.description' => 'Surrah keeps your spending in one place: log every transaction, sort it into categories, and see your report at the end of the month. No account, no sign-in, and everything stays on your device.',
			'settings.about.offline_note' => 'No account, no sign-in. Everything stays on your device.',
			'settings.about.made_by' => ({required Object version}) => 'Made by Hany Hagar · Version ${version}',
			'settings.about.share_header' => 'Share and rate',
			'settings.about.rate.title' => 'Rate Surrah on Google Play',
			'settings.about.rate.subtitle' => 'A rating helps if you like the app',
			'settings.about.share.title' => 'Share the app',
			'settings.about.share.subtitle' => 'Send the link to your friends',
			'settings.about.legal_header' => 'Legal',
			'settings.about.privacy.title' => 'Privacy policy',
			'settings.about.privacy.subtitle' => 'What is kept and how',
			'settings.about.terms.title' => 'Terms of use',
			'settings.about.terms.subtitle' => 'Rules for using the app',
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
			'transactions.title' => 'Transactions',
			'transactions.manage.newTransaction' => 'New transaction',
			'transactions.manage.editTransaction' => 'Edit transaction',
			'transactions.manage.expense' => 'Expense',
			'transactions.manage.income' => 'Income',
			'transactions.manage.amount' => 'Amount',
			'transactions.manage.category' => 'Category',
			'transactions.manage.date' => 'Date',
			'transactions.manage.today' => 'Today',
			'transactions.manage.note' => 'Note',
			'transactions.manage.optional' => 'Optional',
			'transactions.manage.noteHint' => 'Add a note (optional)',
			'transactions.manage.save' => 'Save',
			'transactions.manage.amountRequired' => 'Enter an amount greater than zero',
			'transactions.manage.categoryRequired' => 'Choose a category',
			_ => null,
		};
	}
}
