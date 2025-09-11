import 'package:flutter/material.dart';
import 'package:intern_test/core/utils/intent_utils.dart';
import 'package:intern_test/core/widgets/location_tile.dart';
import 'package:intern_test/core/widgets/search_box.dart';
import 'package:intern_test/models/location_model.dart';
import 'package:intern_test/providers/location_provider.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<LocationProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                children: [
                  SearchBox(
                    hintText: "Enter keyword",
                    controller: provider.searchController,
                    onChange: provider.onSearchChange,
                    onClear: provider.onClear,
                    isLoading: provider.isLoading,
                  ),
                  SizedBox(height: 8),
                  Expanded(
                    child: ListView.separated(
                      itemCount: provider.locations.length,
                      separatorBuilder: (_, __) => SizedBox(height: 4),
                      itemBuilder: (context, item) {
                        LocationModel loc = provider.locations[item];
                        return LocationTile(
                          title: loc.title,
                          query: provider.searchController.text,
                          onTap: () => IntentUtils.openInMaps(
                            lat: loc.position!.lat!,
                            lng: loc.position!.lng!,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
