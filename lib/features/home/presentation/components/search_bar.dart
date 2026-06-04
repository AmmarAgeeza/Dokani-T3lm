import 'package:dokani_t3lm/core/util/app_import.dart';

class SearchBarWithIcon extends StatelessWidget {
  const SearchBarWithIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: AbsorbPointer(
        child: AppTextFormField(
          prefixIcon: Icon(Icons.search, color: AppColors.textGrey),
          hint: 'Search',
        ),
      ),
    );
  }
}
