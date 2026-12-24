import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/presentation/features/recap/bloc/recap_state.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_cities_slide.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_countries_slide.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_day_slide.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_days_slide.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_distance_slide.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_fave_slide.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_personality_slide.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_photos_slide.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_summary_slide.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_trip_slide.dart';

/// The content of one recap slide.
class RecapSlideView extends StatelessWidget {
  const RecapSlideView({
    super.key,
    required this.slide,
    required this.recap,
    required this.photos,
    required this.outlines,
    required this.countryLabels,
    required this.progress,
    required this.onShare,
    required this.onBack,
  });

  final RecapSlide slide;
  final TravelRecap recap;
  final Map<String, Uint8List> photos;
  final List<CountryOutline> outlines;
  final Map<String, GeoPoint> countryLabels;
  final Animation<double> progress;
  final VoidCallback onShare;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final trip = recap.biggestTrip;
    final day = recap.busiestDay;
    final personality = recap.personality;
    final peak = recap.peakHour;
    final favorite = recap.favorite;
    // Slides without data are never played (see RecapSlides), so the
    // empty fallbacks below are only a safety net.
    return switch (slide) {
      RecapSlide.days => RecapDaysSlide(
        recap: recap,
        photos: photos,
        progress: progress,
      ),
      RecapSlide.countries => RecapCountriesSlide(
        recap: recap,
        outlines: outlines,
        labels: countryLabels,
        progress: progress,
      ),
      RecapSlide.distance => RecapDistanceSlide(
        recap: recap,
        outlines: outlines,
        progress: progress,
      ),
      RecapSlide.cities => RecapCitiesSlide(
        recap: recap,
        photos: photos,
        progress: progress,
      ),
      RecapSlide.trip when trip != null => RecapTripSlide(
        trip: trip,
        outlines: outlines,
        progress: progress,
      ),
      RecapSlide.photos => RecapPhotosSlide(
        recap: recap,
        photos: photos,
        progress: progress,
      ),
      RecapSlide.busiestDay when day != null => RecapDaySlide(
        day: day,
        photos: photos,
        progress: progress,
      ),
      RecapSlide.personality when personality != null && peak != null =>
        RecapPersonalitySlide(
          personality: personality,
          peakHour: peak,
          hourCounts: recap.hourCounts,
          progress: progress,
        ),
      RecapSlide.favorite when favorite != null => RecapFaveSlide(
        favorite: favorite,
        progress: progress,
      ),
      RecapSlide.summary => RecapSummarySlide(
        recap: recap,
        photos: photos,
        progress: progress,
        onShare: onShare,
        onBack: onBack,
      ),
      _ => const SizedBox.shrink(),
    };
  }
}
