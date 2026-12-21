import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';

/// The Map tab's draggable bottom sheet: a handle that stays at the top
/// while the list scrolls under it, an inset [header] and [rows] that
/// reach into the side padding. It never grows past [MapSizes.sheetMax],
/// so the map stays in view; [collapse] lets the page shrink it.
class MapSheet extends StatefulWidget {
  const MapSheet({
    super.key,
    required this.header,
    required this.rows,
    required this.bottomPadding,
    this.collapse,
  });

  final List<Widget> header;
  final List<Widget> rows;

  /// Room left under the list for the floating tab bar.
  final double bottomPadding;

  /// Shrinks the sheet to its smallest height when fired, e.g. on a map tap.
  final SheetCollapse? collapse;

  @override
  State<MapSheet> createState() => _MapSheetState();
}

/// Tells the Map tab's sheet to shrink, so more of the map shows.
class SheetCollapse extends ChangeNotifier {
  /// Shrinks the sheet on screen.
  void call() => notifyListeners();
}

class _MapSheetState extends State<MapSheet> {
  // Owned here, not by the page: the trips and places sheets swap, and a
  // controller can only drive one sheet at a time.
  final _size = DraggableScrollableController();

  static const _radius = BorderRadius.vertical(
    top: Radius.circular(MapSizes.sheetRadius),
  );

  @override
  void initState() {
    super.initState();
    widget.collapse?.addListener(_shrink);
  }

  @override
  void didUpdateWidget(MapSheet old) {
    super.didUpdateWidget(old);
    if (old.collapse == widget.collapse) return;
    old.collapse?.removeListener(_shrink);
    widget.collapse?.addListener(_shrink);
  }

  @override
  void dispose() {
    widget.collapse?.removeListener(_shrink);
    _size.dispose();
    super.dispose();
  }

  void _shrink() {
    if (!_size.isAttached || _size.size <= MapSizes.sheetMin) return;
    _size.animateTo(
      MapSizes.sheetMin,
      duration: MapSizes.sheetCollapse,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      controller: _size,
      initialChildSize: MapSizes.sheetStart,
      minChildSize: MapSizes.sheetMin,
      maxChildSize: MapSizes.sheetMax,
      // No snapping: a snap ends with no speed left, so a flick would stop
      // at the sheet's top instead of carrying on into the list.
      builder: (context, controller) => DecoratedBox(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: _radius,
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowBrown18,
              offset: Offset(0, -AppSizes.shadowSoftY),
              blurRadius: AppSizes.shadowLgBlur,
            ),
          ],
        ),
        // Rows scrolled up are cut at the rounded top, never drawn over it;
        // the transparent Material lets row ink show on the white sheet.
        child: Material(
          type: MaterialType.transparency,
          borderRadius: _radius,
          clipBehavior: Clip.antiAlias,
          child: CustomScrollView(
            controller: controller,
            // No iOS bounce: a flick that shrinks the sheet hands its leftover
            // speed to the list, which would stretch past its top and spring
            // back up, looking like the sheet jumping.
            physics: const ClampingScrollPhysics(),
            slivers: [
              // Part of the scroll view, so dragging it moves the sheet.
              const SliverPersistentHeader(
                pinned: true,
                delegate: _HandleHeader(),
              ),
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  MapSizes.sheetPaddingH - MapSizes.rowInset,
                  0,
                  MapSizes.sheetPaddingH - MapSizes.rowInset,
                  widget.bottomPadding,
                ),
                sliver: SliverList.list(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: MapSizes.rowInset,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: widget.header,
                      ),
                    ),
                    const SizedBox(height: MapSizes.sheetGap),
                    ...widget.rows,
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The sheet's grab handle on a white strip that rows scroll under.
class _HandleHeader extends SliverPersistentHeaderDelegate {
  const _HandleHeader();

  static const _height =
      MapSizes.sheetPaddingTop + AppSizes.sheetHandleHeight + MapSizes.sheetGap;

  @override
  double get minExtent => _height;

  @override
  double get maxExtent => _height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlaps) {
    return ColoredBox(
      color: AppColors.surface,
      child: Align(
        alignment: Alignment.topCenter,
        child: Padding(
          padding: const EdgeInsets.only(top: MapSizes.sheetPaddingTop),
          child: Container(
            width: AppSizes.sheetHandleWidth,
            height: AppSizes.sheetHandleHeight,
            decoration: BoxDecoration(
              color: AppColors.handle,
              borderRadius: BorderRadius.circular(AppSizes.radiusFull),
            ),
          ),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(_HandleHeader old) => false;
}
