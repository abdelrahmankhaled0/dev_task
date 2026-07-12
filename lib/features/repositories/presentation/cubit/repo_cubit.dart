import 'package:dev_task/features/repositories/data/models/repo_model.dart';
import 'package:dev_task/features/repositories/data/repo/repositories_repo.dart';
import 'package:dev_task/features/repositories/presentation/cubit/repo_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RepoCubit extends Cubit<RepoStates> {
  RepoCubit() : super(RepoInitialState());
  static RepoCubit get(BuildContext context) =>
      BlocProvider.of<RepoCubit>(context);

  List<RepoModel> repositories = [];
  List<RepoModel> fillteredRepositories = [];
  int currentPage = 1;
  bool isFetchingMore = false;

  final searchController = TextEditingController();

  void getFillteredRepositories(String searchKey) {
    if (searchKey.isEmpty) {
      fillteredRepositories = List.from(repositories);
    } else {
      fillteredRepositories = repositories.where((repo) {
        final name = repo.name.toLowerCase().trim();
        final searchLower = searchKey.toLowerCase().trim();
        return name.contains(searchLower);
      }).toList();
    }
    emit(RepoSuccessState());
  }

  Future<void> getrepos({bool isRefresh = false}) async {
    emit(RepoLoadingState());
    if (isRefresh) {
      currentPage = 1;
      repositories.clear();
      emit(RepoLoadingState());
    }
    if (!isRefresh && repositories.isNotEmpty) {
      isFetchingMore = true;
      emit(RepoLoadMoreLoadingState());
    }
    var newRepos = await RepositoriesRepo.getRepos(page: currentPage);

    if (newRepos!.isNotEmpty) {
      repositories.addAll(newRepos);
      fillteredRepositories = List.from(repositories);
      currentPage++;
      isFetchingMore = false;
      emit(RepoSuccessState());
    } else {
      isFetchingMore = false;
      if (repositories.isEmpty) {
        emit(RepoErrorState(error: "No data found"));
      } else {
        emit(RepoSuccessState());
      }
    }
  }
}
