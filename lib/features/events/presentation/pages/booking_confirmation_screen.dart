import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import '../../domain/entities/event.dart';

class BookingConfirmationScreen extends StatefulWidget {
  final Event event;
  const BookingConfirmationScreen({super.key, required this.event});

  @override
  State<BookingConfirmationScreen> createState() => _BookingConfirmationScreenState();
}

class _BookingConfirmationScreenState extends State<BookingConfirmationScreen> {

  bool _isBooking = true;

  @override
  void initState() {
    super.initState();
    _simulateBooking();
  }

  void _simulateBooking() async {
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() {
        _isBooking = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          child: _isBooking ? _buildLoading() : _buildSuccess(),
        ),
      ),
    );
  }

  Widget _buildLoading() {
    return Column(
      key: const ValueKey('loading'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const CircularProgressIndicator(),
        const SizedBox(height: 24),
        Text('Booking your spot for\n${widget.event.title}...', textAlign: TextAlign.center, style: const TextStyle(fontSize: 18)),
      ],
    );
  }

  Widget _buildSuccess() {
    return Padding(
      key: const ValueKey('success'),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 150,
            child: Lottie.network(
              'https://lottie.host/801cd630-f947-49f3-8b7a-a23bf7411bc2/Y86p4mD65q.json',
              repeat: false,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Booking Confirmed!',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Text(
            'You are all set for ${widget.event.title}. We have added it to your dashboard.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 48),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                context.go('/dashboard');
              },
              child: const Text('Go to Dashboard'),
            ),
          ),
        ],
      ),
    );
  }
}
