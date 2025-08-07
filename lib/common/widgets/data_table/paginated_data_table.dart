import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:on_time_delivery/common/widgets/loaders/animation_loader.dart';
import 'package:on_time_delivery/utils/constants/colors.dart';
import 'package:on_time_delivery/utils/constants/image_strings.dart';

import '../../../utils/constants/dimensions.dart';

class OPaginatedDataTable extends StatelessWidget {
  const OPaginatedDataTable({
    super.key,
    required this.columns,
    required this.source,
    this.rowsPerPage = 10,
    this.tableHeight, // 760
    this.onPageChanged,
    this.sortColumnIndex,
    this.dataRowHeight, // xl * 2
    this.sortAscending = true,
    this.minWidth, // 1000
  });

  final bool sortAscending;
  final int? sortColumnIndex;
  final int rowsPerPage;
  final DataTableSource source;
  final List<DataColumn> columns;
  final Function(int)? onPageChanged;
  final double? dataRowHeight;
  final double? tableHeight;
  final double? minWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: tableHeight ?? Dimensions.height100 * 6,
      child: Theme(
        data: Theme.of(context).copyWith(
          cardTheme: const CardThemeData(color: Colors.white, elevation: 0),
        ),
        child: PaginatedDataTable2(
          source: source,
          columns: columns,
          columnSpacing: Dimensions.height10,
          minWidth: minWidth ?? Dimensions.width100 * 6,
          dividerThickness: 0,
          horizontalMargin: Dimensions.width10,
          rowsPerPage: rowsPerPage,
          showFirstLastButtons: true,
          showCheckboxColumn: true,
          sortAscending: sortAscending,
          onPageChanged: onPageChanged,
          dataRowHeight: dataRowHeight ?? Dimensions.height50,
          renderEmptyRowsInTheEnd: false,
          onRowsPerPageChanged: (noOfRows) {},
          sortColumnIndex: sortColumnIndex,
          headingTextStyle: Theme.of(context).textTheme.titleMedium,
          headingRowColor: WidgetStateProperty.resolveWith(
            (states) => OColors.primaryBackground,
          ),
          empty: AnimationLoaderWidget(
            text: 'Nothing Found',
            animation: OImages.appLogo,
          ),
          headingRowDecoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(Dimensions.height20),
              topRight: Radius.circular(Dimensions.height20),
            ),
          ),
          sortArrowBuilder: (bool ascending, bool sorted) {
            if (sorted) {
              return Icon(
                ascending ? Iconsax.arrow_up_3 : Iconsax.arrow_down,
                size: Dimensions.height15,
              );
            } else {
              return Icon(Iconsax.arrow_3, size: Dimensions.height15);
            }
          },
          // sortArrowAlwaysVisible: true,
          // sortArrowIcon: Icons.line_axis,
        ),
      ),
    );
  }
}
