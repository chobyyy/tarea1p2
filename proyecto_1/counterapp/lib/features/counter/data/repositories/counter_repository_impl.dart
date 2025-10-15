import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/counter.dart';
import '../../domain/repositories/counter_repository.dart';
import '../datasources/counter_local_data_source.dart';

class CounterRepositoryImpl implements CounterRepository {
  final CounterLocalDataSource localDataSource;

  CounterRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, Counter>> getCounter() async {
    try {
      final localCounter = await localDataSource.getLastCounter();
      return Right(localCounter);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, Counter>> incrementCounter() async {
     try {
      final localCounter = await localDataSource.incrementCounter();
      return Right(localCounter);
    } on CacheException {
      return Left(CacheFailure());
    }
  }
}
