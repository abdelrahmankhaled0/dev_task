class RepoStates {}

class RepoInitialState extends RepoStates {}

class RepoLoadingState extends RepoStates {}

class RepoSuccessState extends RepoStates {}

class RepoErrorState extends RepoStates {
  final String error;

  RepoErrorState({required this.error});
}

class RepoLoadMoreLoadingState extends RepoStates {}
