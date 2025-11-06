import 'package:flutter/material.dart';
import 'package:newpro9/modules/counter/cubit/cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newpro9/modules/counter/cubit/states.dart';


class counter_screen extends StatelessWidget {
  int counter = 1;


  @override
  Widget build(BuildContext context) {

    return BlocProvider(
      create:(BuildContext context) => CounterCubit(),
      child: BlocConsumer<CounterCubit, CounterStates>(
        listener: (context, state) {},
        builder: (context, state)
          {
            return Scaffold(
              appBar: AppBar(
                centerTitle: true,
                backgroundColor: Colors.blueGrey,
                title: Text(
                  'Counter',
                  style: TextStyle(
                    fontSize: 30,
                  ),
                ),
              ),
              body: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.grey,
                      ),
                      child: TextButton(onPressed: ()
                      {
                        CounterCubit.get(context).minus();
                      },
                          child: Text('minus',
                            style: TextStyle(
                              color: Colors.blueGrey,
                              fontWeight: FontWeight.bold,
                              fontSize: 35,
                            ),
                          )
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0,),
                      child: Text(
                        '${CounterCubit.get(context).counter}',
                        style: TextStyle(
                          fontSize: 50,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.grey,
                      ),
                      child: TextButton(onPressed: ()
                      {
                        CounterCubit.get(context).plus();
                      },
                          child: Text('Plus',
                            style: TextStyle(
                              color: Colors.blueGrey,
                              fontWeight: FontWeight.bold,
                              fontSize: 35,
                            ),
                          )
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
      ),
    );
  }
}