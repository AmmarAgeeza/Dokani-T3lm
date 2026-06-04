/// Base screen with bottom navigation bar.
/// Manages switching between Home, Add Product, and Profile screens.
library;

import '../../../../core/util/app_import.dart';
import '../cubits/base_cubit.dart';
import '../cubits/base_state.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import '../../../add_product/presentation/screens/add_product_screen.dart';
import '../cubits/home_cubit.dart';

class BaseScreen extends StatelessWidget {
  const BaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => BaseCubit()),
        BlocProvider(create: (_) => HomeCubit()),
      ],
      child: const BaseScreenContent(),
    );
  }
}

class BaseScreenContent extends StatelessWidget {
  const BaseScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    final screens = [
      const HomeScreen(),
      const AddProductScreen(),
      const ProfileScreen(),
    ];

    return BlocBuilder<BaseCubit, BaseState>(
      builder: (context, state) {
        final currentIndex = state.currentIndex;
        return Scaffold(
          body: screens[currentIndex],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: (index) {
              context.read<BaseCubit>().changeTab(index);
            },
            selectedItemColor: AppColors.primaryGreen,
            unselectedItemColor: AppColors.textGrey,
            selectedIconTheme: IconThemeData(color: AppColors.primaryGreen),
            unselectedIconTheme: IconThemeData(color: AppColors.textGrey),
            selectedLabelStyle: AppTextStyles.mediumWhite12,
            unselectedLabelStyle: AppTextStyles.mediumGreyNav12,
            showSelectedLabels: true,
            showUnselectedLabels: true,
            type: BottomNavigationBarType.fixed,
            elevation: 8,
            items: [
              BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  AppIcons.home,
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    currentIndex == 0
                        ? AppColors.primaryGreen
                        : AppColors.textGrey,
                    BlendMode.srcIn,
                  ),
                ),
                activeIcon: SvgPicture.asset(
                  AppIcons.homeFilled,
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    AppColors.primaryGreen,
                    BlendMode.srcIn,
                  ),
                ),
                label: AppStrings.homeTab,
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  AppIcons.add,
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    currentIndex == 1
                        ? AppColors.primaryGreen
                        : AppColors.textGrey,
                    BlendMode.srcIn,
                  ),
                ),
                activeIcon: SvgPicture.asset(
                  AppIcons.addFilled,
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    AppColors.primaryGreen,
                    BlendMode.srcIn,
                  ),
                ),
                label: AppStrings.addTab,
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  AppIcons.profile,
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    currentIndex == 2
                        ? AppColors.primaryGreen
                        : AppColors.textGrey,
                    BlendMode.srcIn,
                  ),
                ),
                activeIcon: SvgPicture.asset(
                  AppIcons.profileFilled,
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    AppColors.primaryGreen,
                    BlendMode.srcIn,
                  ),
                ),
                label: AppStrings.profileTab,
              ),
            ],
          ),
        );
      },
    );
  }
}
