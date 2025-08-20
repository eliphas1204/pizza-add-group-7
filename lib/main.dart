import 'package:flutter/material.dart';

void main() {
  runApp(const PizzaApp());
}

class Pizza {
  final String name;
  final String description;
  final String image;

  Pizza({required this.name, required this.description, required this.image});
}

class PizzaApp extends StatelessWidget {
  const PizzaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pizza Advertisement',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.red, fontFamily: 'Arial'),
      home: const PizzaHomePage(),
    );
  }
}

class PizzaHomePage extends StatefulWidget {
  const PizzaHomePage({super.key});

  @override
  State<PizzaHomePage> createState() => _PizzaHomePageState();
}

class _PizzaHomePageState extends State<PizzaHomePage>
    with TickerProviderStateMixin {
  final List<Pizza> pizzas = [
    Pizza(
      name: 'KEISHA',
      description:
          'Pizza in Italian flat food, best one made in Italy. The biggest pizza in the world! Order now.',
      image: 'assets/images/01.png',
    ),
    Pizza(
      name: 'RUDO',
      description:
          'Pizza in Italian flat food, best one served in The Naples area. It is made with different toppings.',
      image: 'assets/images/02.png',
    ),
    Pizza(
      name: 'RUFARO',
      description:
          'Pizza is an Italian food that was created in Italy The Naples area. It is made with different toppings.',
      image: 'assets/images/03.png',
    ),
    Pizza(
      name: 'TATIANA',
      description:
          'Pizza is an Italian food that was created in Italy The Naples area. It is made with different toppings.',
      image: 'assets/images/04.png',
    ),
  ];

  int selectedPizzaIndex = 0;
  late AnimationController _rotationController;
  late AnimationController _fadeController;
  late Animation<double> _rotationAnimation;
  late Animation<double> _fadeInAnimation;

  @override
  void initState() {
    super.initState();

    _rotationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _rotationAnimation = Tween<double>(begin: 0, end: 0.5).animate(
      CurvedAnimation(parent: _rotationController, curve: Curves.easeInOut),
    );

    _fadeInAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeOut));

    // Start initial animation
    _fadeController.value = 1.0;
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  void onPizzaTap(int index) async {
    if (selectedPizzaIndex == index) return;

    // Start rotation and fade out current pizza
    _rotationController.reset();
    _rotationController.forward();
    await _fadeController.reverse();

    // Change the pizza
    setState(() {
      selectedPizzaIndex = index;
    });

    // Fade in new pizza
    _fadeController.forward();
  }

  Widget buildLogo() {
    return Container(
      width: 50,
      height: 50,
      decoration: const BoxDecoration(
        color: Colors.red,
        shape: BoxShape.circle,
      ),
      child: const Center(
        child: Text(
          'Pizza\nHut',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget buildMenuBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(width: 80),
        ...['Home', 'Specialities', 'About us', 'Contact'].map(
          (item) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              item,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildPizzaDetails() {
    final pizza = pizzas[selectedPizzaIndex];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 40),
        const Text(
          "Today's Special",
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 14,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          pizza.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 28,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: 280,
          child: Text(
            pizza.description,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black54,
              height: 1.4,
            ),
          ),
        ),
        const SizedBox(height: 40),
        buildPizzaSelector(),
      ],
    );
  }

  Widget buildPizzaSelector() {
    return Row(
      children: List.generate(pizzas.length, (index) {
        final isSelected = index == selectedPizzaIndex;
        return GestureDetector(
          onTap: () => onPizzaTap(index),
          child: Container(
            margin: const EdgeInsets.only(right: 16),
            child: Column(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: isSelected
                        ? Border.all(color: Colors.red, width: 2)
                        : null,
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      pizzas[index].image,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 50,
                          height: 50,
                          decoration: const BoxDecoration(
                            color: Colors.grey,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.local_pizza,
                            color: Colors.white,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: isSelected ? 20 : 0,
                  height: 3,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget buildMainPizza() {
    final pizza = pizzas[selectedPizzaIndex];
    return AnimatedBuilder(
      animation: Listenable.merge([_rotationController, _fadeController]),
      builder: (context, child) {
        return Transform.rotate(
          angle: _rotationAnimation.value * 2 * 3.14159,
          child: Opacity(
            opacity: _fadeInAnimation.value,
            child: Image.asset(
              pizza.image,
              width: 320,
              height: 320,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 320,
                  height: 320,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.local_pizza,
                    size: 100,
                    color: Colors.white,
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F6),
      body: Center(
        child: Container(
          width: 900,
          height: 500,
          margin: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Background decorative circle
              Positioned(
                right: -100,
                top: 50,
                child: Container(
                  width: 400,
                  height: 400,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              // Main content
              Padding(
                padding: const EdgeInsets.all(40),
                child: Row(
                  children: [
                    // Left side - Logo and details
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [buildLogo(), buildPizzaDetails()],
                      ),
                    ),
                    // Right side - Main pizza image
                    Expanded(flex: 2, child: Center(child: buildMainPizza())),
                  ],
                ),
              ),
              // Top navigation
              Positioned(top: 30, left: 0, right: 0, child: buildMenuBar()),
            ],
          ),
        ),
      ),
    );
  }
}
