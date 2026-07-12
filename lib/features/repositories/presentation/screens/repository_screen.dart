import 'dart:developer';

import 'package:dev_task/features/repositories/presentation/cubit/repo_cubit.dart';
import 'package:dev_task/features/repositories/presentation/cubit/repo_states.dart';
import 'package:dev_task/features/repositories/presentation/widgets/repo_build_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:url_launcher/url_launcher.dart';

class RepositoryScreen extends StatefulWidget {
  const RepositoryScreen({super.key});

  @override
  State<RepositoryScreen> createState() => _RepositoryScreenState();
}

class _RepositoryScreenState extends State<RepositoryScreen> {
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    scrollController.addListener(onScroll);
    super.initState();
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void onScroll() {
    final cubit = RepoCubit.get(context);
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent * 0.9) {
      if (cubit.state is! RepoLoadingState && !cubit.isFetchingMore) {
        cubit.getrepos();
      }
    }
  }

  Future<void> openLink(BuildContext context, String uriString) async {
    try {
      final Uri url = Uri.parse(uriString);
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        Fluttertoast.showToast(
          msg: "Unable to open this link",
          backgroundColor: Colors.red,
        );
      }
    } on Exception catch (_) {
      Fluttertoast.showToast(
        msg: "Unable to open this link",
        backgroundColor: Colors.red,
      );
    }
  }

  void showOptionsDialog(BuildContext context, var repo) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Text(
            "Open Link",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade800,
            ),
          ),
          content: Text(
            "Choose which link you want to visit for ${repo.name}:",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                openLink(context, repo.ownerHtmlUrl);
              },
              child: const Text(
                "User Profile",
                style: TextStyle(
                  color: Colors.amber,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
                openLink(context, repo.repoHtmlUrl);
              },
              child: const Text("Repository"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RepoCubit, RepoStates>(
      listener: (context, state) {
        if (state is RepoErrorState) {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
          Fluttertoast.showToast(msg: state.error, backgroundColor: Colors.red);
          log(state.error);
        }
      },
      builder: (context, state) {
        var cubit = RepoCubit.get(context);

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            scrolledUnderElevation: 0,
            title: const Text("Square Repositories"),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextFormField(
                  cursorColor: Colors.grey,
                  onChanged: (value) {
                    cubit.getFillteredRepositories(value);
                  },
                  controller: cubit.searchController,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.all(8),

                    filled: true,
                    fillColor: Colors.grey.shade300,
                    prefixIcon: Icon(Icons.search, color: Colors.grey.shade600),
                    border: OutlineInputBorder(borderSide: BorderSide.none),
                  ),
                ),
                Gap(10),

                Expanded(
                  child: state is RepoLoadingState
                      ? RepoBuildShimmer()
                      : cubit.fillteredRepositories.isEmpty
                      ? Center(
                          child: Text(
                            "No Matched Repostories",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      : RefreshIndicator(
                          onRefresh: () => cubit.getrepos(isRefresh: true),
                          child: ListView.builder(
                            controller: scrollController,
                            shrinkWrap: true,
                            physics: BouncingScrollPhysics(),
                            itemCount: cubit.fillteredRepositories.length,
                            itemBuilder: (context, index) {
                              if (index >= cubit.fillteredRepositories.length) {
                                return const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 16.0),
                                  child: Center(
                                    child: CircularProgressIndicator(
                                      color: Colors.amber,
                                    ),
                                  ),
                                );
                              }
                              var repo = cubit.fillteredRepositories[index];

                              return Container(
                                margin: EdgeInsets.symmetric(vertical: 8),
                                decoration: BoxDecoration(
                                  color: repo.fork == false
                                      ? Colors.greenAccent.shade200
                                      : Colors.white,
                                  border: Border.all(
                                    color: Colors.grey.shade300,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: InkWell(
                                  onTap: () {
                                    openLink(context, repo.repoHtmlUrl);
                                  },
                                  onLongPress: () =>
                                      showOptionsDialog(context, repo),
                                  child: ListTile(
                                    leading: SizedBox(
                                      width: 50,
                                      child: Text(
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        repo.name,
                                      ),
                                    ),

                                    title: Text(repo.usernameLogin),
                                    subtitle: Text(
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      repo.description ?? "No Discription",
                                    ),
                                    trailing: Icon(Icons.share),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
