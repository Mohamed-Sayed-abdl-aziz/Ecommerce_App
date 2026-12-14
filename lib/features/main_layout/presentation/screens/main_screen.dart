import 'package:ecommerce_app/core/utils/app_colors.dart';
import 'package:ecommerce_app/core/widgets/app_dialog.dart';
import 'package:ecommerce_app/features/favourite/presentation/cubit/favourite_cubit.dart';
import 'package:ecommerce_app/features/favourite/presentation/screens/favourite_screen.dart';
import 'package:ecommerce_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:ecommerce_app/features/home/presentation/screens/home_screen.dart';
import 'package:ecommerce_app/features/products/data/repositories/products_repository.dart';
import 'package:ecommerce_app/features/search/presentation/screens/search_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BlocListener<FavouriteCubit, FavouriteState>(
      listener: (context, state) {
        if (state is FavouriteError) {
          AppDialog.showErrorUi(context: context, error: state.error);
        }
      },
      child: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: [
            BlocProvider(
              create: (context) =>
                  HomeCubit(repository: context.read<ProductsRepository>())
                    ..getHomeData(),
              child: const HomeScreen(),
            ),
            SearchScreen.create(),
            const FavouriteScreen(),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          selectedItemColor: AppColors.primaryColor,
          backgroundColor: AppColors.backgroundColor,
          onTap: (index) {
            FocusManager.instance.primaryFocus?.unfocus();
            setState(() => _currentIndex = index);
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: 'Home',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              label: 'Favourite',
            ),
          ],
        ),
      ),
    );
  }
}
