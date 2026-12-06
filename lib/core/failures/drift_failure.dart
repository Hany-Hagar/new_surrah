import 'dart:async';
import 'failure.dart';
import 'package:drift/drift.dart';
import '../../translations/generated/translations.g.dart';
import 'package:sqlite3/common.dart' show SqliteException;

class DriftFailure extends Failure {
  const DriftFailure(super.message);

  static Failure handle(Object error) {
    final d = t.failure.drift;
    final kind = _classify(error);

    final message = switch (kind) {
      _Kind.io => d.io,
      _Kind.check => d.check,
      _Kind.query => d.query,
      _Kind.syntax => d.syntax,
      _Kind.closed => d.closed,
      _Kind.locked => d.locked,
      _Kind.unique => d.unique,
      _Kind.timeout => d.timeout,
      _Kind.trigger => d.trigger,
      _Kind.notNull => d.notNull,
      _Kind.rollback => d.rollback,
      _Kind.notFound => d.notFound,
      _Kind.diskFull => d.diskFull,
      _Kind.readOnly => d.readOnly,
      _Kind.corrupted => d.corrupted,
      _Kind.permission => d.permission,
      _Kind.cannotOpen => d.cannotOpen,
      _Kind.constraint => d.constraint,
      _Kind.foreignKey => d.foreignKey,
      _Kind.unknown => _rawText(error),
      _Kind.invalidData => d.invalidData,
      _Kind.outOfMemory => d.outOfMemory,
      _Kind.notDatabase => d.notDatabase,
      _Kind.interrupted => d.interrupted,
      _Kind.missingSchema => d.missingSchema,
    };

    return DriftFailure(message);
  }
}

enum _Kind {
  io,
  check,
  query,
  syntax,
  closed,
  locked,
  unique,
  timeout,
  trigger,
  notNull,
  unknown,
  rollback,
  notFound,
  diskFull,
  readOnly,
  corrupted,
  permission,
  cannotOpen,
  constraint,
  foreignKey,
  invalidData,
  outOfMemory,
  notDatabase,
  interrupted,
  missingSchema,
}

_Kind _classify(Object error) {
  if (error is SqliteException) return _classifySqlite(error);

  if (error is DriftWrappedException) {
    final cause = error.cause;
    if (cause != null && !identical(cause, error)) {
      final inner = _classify(cause);
      if (inner != _Kind.unknown) return inner;
    }
    return _Kind.query;
  }

  if (error is CouldNotRollBackException) return _Kind.rollback;
  if (error is InvalidDataException) return _Kind.invalidData;
  if (error is TimeoutException) return _Kind.timeout;
  if (error is StateError) return _classifyStateError(error);

  return _Kind.unknown;
}

_Kind _classifyStateError(StateError error) {
  final m = error.message.toLowerCase();
  if (m.contains('no element')) return _Kind.notFound;
  if (m.contains('closed')) return _Kind.closed;
  return _Kind.unknown;
}

_Kind _classifySqlite(SqliteException e) {
  switch (e.extendedResultCode) {
    case 2067:
    case 1555:
      return _Kind.unique;
    case 787:
      return _Kind.foreignKey;
    case 1299:
      return _Kind.notNull;
    case 275:
      return _Kind.check;
    case 1811:
      return _Kind.trigger;
  }

  final msg = e.message.toLowerCase();

  switch (e.resultCode) {
    case 19:
      if (msg.contains('unique') || msg.contains('primary key')) {
        return _Kind.unique;
      }
      if (msg.contains('foreign key')) return _Kind.foreignKey;
      if (msg.contains('not null')) return _Kind.notNull;
      if (msg.contains('check')) return _Kind.check;
      return _Kind.constraint;
    case 5:
    case 6:
      return _Kind.locked;
    case 9:
      return _Kind.interrupted;
    case 8:
      return _Kind.readOnly;
    case 13:
      return _Kind.diskFull;
    case 11:
      return _Kind.corrupted;
    case 26:
      return _Kind.notDatabase;
    case 14:
      return _Kind.cannotOpen;
    case 3:
    case 23:
      return _Kind.permission;
    case 10:
      return _Kind.io;
    case 7:
      return _Kind.outOfMemory;
  }

  if (msg.contains('unique constraint')) return _Kind.unique;
  if (msg.contains('foreign key constraint')) return _Kind.foreignKey;
  if (msg.contains('not null constraint')) return _Kind.notNull;
  if (msg.contains('check constraint')) return _Kind.check;
  if (msg.contains('database is locked') || msg.contains('database is busy')) {
    return _Kind.locked;
  }
  if (msg.contains('no such table') || msg.contains('no such column')) {
    return _Kind.missingSchema;
  }
  if (msg.contains('syntax error')) return _Kind.syntax;
  if (msg.contains('readonly') || msg.contains('read-only')) {
    return _Kind.readOnly;
  }
  if (msg.contains('disk is full') ||
      msg.contains('database or disk is full')) {
    return _Kind.diskFull;
  }
  if (msg.contains('malformed')) return _Kind.corrupted;
  if (msg.contains('not a database')) return _Kind.notDatabase;
  if (msg.contains('unable to open')) return _Kind.cannotOpen;

  return _Kind.query;
}

String _rawText(Object error) {
  if (error is SqliteException) return error.message;
  return error.toString();
}
