/// Home screen displaying product list with search and header.
/// Shows products in a list layout with search functionality.
library;

import '../../../../core/util/app_import.dart';
import '../components/app_header.dart';
import '../components/products_list.dart';
import '../components/search_bar.dart';
import '../cubits/home_cubit.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Load products when screen initializes
    context.read<HomeCubit>().loadProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppHeader(),
      backgroundColor: AppColors.lightBackground,
      body: SafeArea(
        child: Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SearchBarWithIcon(),
            ),
            const SizedBox(height: 24),
            // Products Section
            ProductsList(),
          ],
        ),
      ),
    );
  }
}
