import 'package:flutter/material.dart';

import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/utils/app_routes.dart';
import '../../../../../core/widgets/custom_search_field.dart';
import '../../../../../core/widgets/section_title.dart';
import '../../../../../data/local/quran/suras_dummy_data.dart';
import '../../../../../models/sura_model.dart';
import '../../widges/recent_sura_card.dart';
import '../../widges/sura_list_item.dart';


class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  final TextEditingController _searchController = TextEditingController();

  late List<SuraModel> allSuras;
  late List<SuraModel> filteredSuras;

  final List<SuraModel> recentSuras = dummySuras.take(2).toList();

  @override
  void initState() {
    super.initState();
    allSuras = dummySuras;
    filteredSuras = allSuras;
  }

  void _filterSuras(String query) {
    final trimmed = query.trim().toLowerCase();

    if (trimmed.isEmpty) {
      setState(() => filteredSuras = allSuras);
      return;
    }

    setState(() {
      filteredSuras = allSuras.where((sura) {
        return sura.englishName.toLowerCase().contains(trimmed) ||
            sura.arabicName.contains(trimmed) ||
            sura.index.toString().contains(trimmed);
      }).toList();
    });
  }

  void _openSuraDetails(SuraModel sura) {
    Navigator.pushNamed(context, AppRoutes.suraDetails, arguments: sura);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(AppAssets.homeBg, fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: Container(color: AppColors.darkBg.withOpacity(.72)),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  Image.asset(AppAssets.islamiLogo, height: 90),
                  const SizedBox(height: 18),

                  /// Search
                  CustomSearchField(
                    controller: _searchController,
                    hintText: AppStrings.suraName,
                    onChanged: _filterSuras,
                  ),

                  const SizedBox(height: 20),

                  /// content
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SectionTitle('Most Recently'),
                          const SizedBox(height: 12),

                          SizedBox(
                            height: 150,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: recentSuras.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(width: 12),
                              itemBuilder: (context, index) {
                                final sura = recentSuras[index];
                                return RecentSuraCard(
                                  sura: sura,
                                  onTap: () => _openSuraDetails(sura),
                                );
                              },
                            ),
                          ),

                          const SizedBox(height: 20),
                          const SectionTitle('Suras List'),
                          const SizedBox(height: 10),

                          ListView.separated(
                            itemCount: filteredSuras.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            separatorBuilder: (_, __) => Divider(
                              color: AppColors.primaryGold.withOpacity(.35),
                              height: 1,
                            ),
                            itemBuilder: (context, index) {
                              final sura = filteredSuras[index];
                              return SuraListItem(
                                sura: sura,
                                onTap: () => _openSuraDetails(sura),
                              );
                            },
                          ),

                          const SizedBox(height: 90),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
