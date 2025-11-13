import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/counter_provider.dart';

/// Home Screen - Main UI of the Counter App
/// 
/// Demonstrates the use of Consumer widget to listen to provider changes
/// and rebuild only the necessary parts of the widget tree
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Provider Counter App'),
        centerTitle: true,
        elevation: 2,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Title Text
            Text(
              'Counter Value',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Colors.grey[700],
                    fontWeight: FontWeight.w300,
                  ),
            ),
            const SizedBox(height: 20),
            
            // Consumer widget listens to CounterProvider changes
            // Only this widget rebuilds when counter changes
            Consumer<CounterProvider>(
              builder: (context, counterProvider, child) {
                return Container(
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        spreadRadius: 5,
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Text(
                    '${counterProvider.counter}',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                );
              },
            ),
            const SizedBox(height: 40),
            
            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Decrement Button
                FloatingActionButton.extended(
                  onPressed: () {
                    // Access provider without listening to changes
                    Provider.of<CounterProvider>(context, listen: false)
                        .decrement();
                  },
                  heroTag: 'decrement',
                  icon: const Icon(Icons.remove),
                  label: const Text('Decrement'),
                  backgroundColor: Colors.red[400],
                ),
                const SizedBox(width: 20),
                
                // Increment Button
                FloatingActionButton.extended(
                  onPressed: () {
                    // Alternative way: using context.read()
                    context.read<CounterProvider>().increment();
                  },
                  heroTag: 'increment',
                  icon: const Icon(Icons.add),
                  label: const Text('Increment'),
                  backgroundColor: Colors.green[400],
                ),
              ],
            ),
            const SizedBox(height: 20),
            
            // Reset Button
            OutlinedButton.icon(
              onPressed: () {
                context.read<CounterProvider>().reset();
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Reset'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
            ),
            
            const SizedBox(height: 60),
            
            // Info Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 40),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue[200]!),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Colors.blue[700],
                    size: 32,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'State Management with Provider',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue[900],
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'This app demonstrates Flutter state management using the Provider pattern with ChangeNotifier.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.blue[800],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
