import 'package:dartz/dartz.dart';

import '../errors/failure.dart';

export 'package:dartz/dartz.dart' show Either, Left, Right, Unit, unit;

/// Async result type returned by repositories and services.
typedef FutureResult<T> = Future<Either<Failure, T>>;

/// Synchronous result type returned by pure logic helpers.
typedef Result<T> = Either<Failure, T>;

/// JSON map alias.
typedef JsonMap = Map<String, dynamic>;

