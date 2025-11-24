import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../mvi/counter_viewmodel.dart';
import '../mvi/counter_intent.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CounterViewModel>();
    final state = vm.state;

    return Scaffold(
      appBar: AppBar(title: const Text("Counter MVI")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Valor actual:",
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Text(
              "${state.value}",
              style: Theme.of(context).textTheme.displayLarge,
            ),
            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () => vm.onIntent(IncrementIntent()),
              child: const Text("Incrementar"),
            ),

            ElevatedButton(
              onPressed: () => vm.onIntent(DecrementIntent()),
              child: const Text("Decrementar"),
            ),

            ElevatedButton(
              onPressed: () => vm.onIntent(ResetIntent()),
              child: const Text("Reiniciar"),
            ),
          ],
        ),
      ),
    );
  }
}
