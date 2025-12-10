abstract class UseCase<Output, Params> { // Am schimbat 'Type' in 'Output'
  Future<Output> call(Params params);
}

class NoParams {}