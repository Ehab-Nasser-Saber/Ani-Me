import 'read_list/data/models/read_list_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../../core/color/colors.dart';
import '../../../../core/global_widgets/media_type_toggle_button.dart';

import 'read_list/presentation/views/read_list_view.dart';
import 'watch_list/data/models/watch_list_model.dart';
import 'watch_list/presentation/views/watch_list_view.dart';

class FavListView extends StatefulWidget {
  const FavListView({
    super.key,
  });

  @override
  State<FavListView> createState() => _FavListViewState();
}

class _FavListViewState extends State<FavListView> {
  FirebaseAuth auth = FirebaseAuth.instance;
  List<WatchListModel> watchList = [];
  List<ReadListModel> readList = [];
  bool isAnime = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 72,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  isAnime ? 'Anime WatchList' : 'Manga ReadList',
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Drag to Delete',
                  style: TextStyle(fontSize: 14, color: secondaryColor),
                ),
              ],
            ),
            MediaTypeToggleButton(
              isAnime: isAnime,
              onToggle: () => setState(() => isAnime = !isAnime),
            ),
          ],
        ),
      ),
      body: isAnime ? WatchListView(auth: auth) : ReadListView(auth: auth),
    );
  }
}
