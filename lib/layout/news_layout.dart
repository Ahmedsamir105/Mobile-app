import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapp/layout/cubit/cubit.dart';
import 'package:newsapp/layout/cubit/states.dart';
import 'package:newsapp/search/search_screen.dart';
import 'package:newsapp/shared/components/components.dart';
import 'package:newsapp/shared/network/remote/dio_helper.dart';

class NewsLayout extends StatelessWidget {
  const NewsLayout({super.key});

  @override
  Widget build(BuildContext context)
  {
    return BlocConsumer<NewsCubit , NewsStates>(
      listener: (context , state){},
      builder: (context , state)
      {
        var cubit = NewsCubit.get(context);
        return Scaffold(
          appBar: AppBar(
            title: Text(
              'News App',
            ),
            actions: [
              IconButton(onPressed: ()
              {
                navigateTo(context, SearchScreen());
              },
                  icon: Icon(Icons.search)),
              IconButton(onPressed: ()
              {
                cubit.changeAppMode();
              },
                  icon: Icon(Icons.dark_mode)),
            ],
          ),
          body: cubit.screens[cubit.currentndex],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: cubit.currentndex,
              onTap: (index)
              {
                cubit.ChangeBottomNavBar(index);
              },
              items: cubit.bottomItems),
        );
      },
    );
  }
}
