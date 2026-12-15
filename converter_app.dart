
import 'package:flutter/material.dart';

// ---------------- UNIT DATA ----------------

enum ConverterType { length, weight, temperature }

class ConverterConfig {
  final String title;
  final String description;
  final ConverterType type;
  final List<String> units;
  final IconData icon;
  final Color color;

  const ConverterConfig({
    required this.title,
    required this.description,
    required this.type,
    required this.units,
    required this.icon,
    required this.color,
  });
}

const List<ConverterConfig> converters = [
  ConverterConfig(
    title: 'Length',
    description: 'Convert distance and measurements',
    type: ConverterType.length,
    units: ['m', 'km', 'cm', 'mm', 'mile', 'ft', 'inch'],
    icon: Icons.straighten,
    color: Color(0xFF6C63FF),
  ),
  ConverterConfig(
    title: 'Weight',
    description: 'Convert mass and weight units',
    type: ConverterType.weight,
    units: ['kg', 'g', 'mg', 'lb', 'oz'],
    icon: Icons.monitor_weight_outlined,
    color: Color(0xFF00A896),
  ),
  ConverterConfig(
    title: 'Temperature',
    description: 'Convert temperature scales',
    type: ConverterType.temperature,
    units: ['C', 'F', 'K'],
    icon: Icons.thermostat,
    color: Color(0xFFFF8C42),
  ),
];

// ---------------- CONVERSION LOGIC ----------------

// Length: base unit = meter
const Map<String, double> lengthFactors = {
  'm': 1,
  'km': 1000,
  'cm': 0.01,
  'mm': 0.001,
  'mile': 1609.344,
  'ft': 0.3048,
  'inch': 0.0254,
};

// Weight: base unit = kilogram
const Map<String, double> weightFactors = {
  'kg': 1,
  'g': 0.001,
  'mg': 0.000001,
  'lb': 0.45359237,
  'oz': 0.028349523125,
};

// Convert through a base unit
double convert(
  double value,
  String from,
  String to,
  Map<String, double> factors,
) {
  final baseValue = value * factors[from]!;
  return baseValue / factors[to]!;
}

// Temperature: base unit = Celsius
double toCelsius(double value, String unit) {
  switch (unit) {
    case 'F':
      return (value - 32) * 5 / 9;
    case 'K':
      return value - 273.15;
    default:
      return value;
  }
}

double fromCelsius(double value, String unit) {
  switch (unit) {
    case 'F':
      return value * 9 / 5 + 32;
    case 'K':
      return value + 273.15;
    default:
      return value;
  }
}

double convertTemperature(
  double value,
  String from,
  String to,
) {
  return fromCelsius(toCelsius(value, from), to);
}

// Main reusable conversion function
double convertValue(
  double value,
  String from,
  String to,
  ConverterType type,
) {
  if (type == ConverterType.length) {
    return convert(value, from, to, lengthFactors);
  }

  if (type == ConverterType.weight) {
    return convert(value, from, to, weightFactors);
  }

  return convertTemperature(value, from, to);
}

// ---------------- HOME SCREEN ----------------

void main() {
  // Conversion tests
  assert((convert(1, 'km', 'm', lengthFactors) - 1000).abs() < 0.0001);
  assert((convert(1, 'kg', 'g', weightFactors) - 1000).abs() < 0.0001);
  assert((convertTemperature(100, 'C', 'F') - 212).abs() < 0.0001);
  assert((convertTemperature(0, 'C', 'K') - 273.15).abs() < 0.0001);

  runApp(const UnitConverterApp());
}

class UnitConverterApp extends StatelessWidget {
  const UnitConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Unit Converter',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F6FC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
        ),
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 18),

              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6C63FF),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.swap_horiz_rounded,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'UNIT CONVERTER',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                      Text(
                        'Smart conversion made simple',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 35),

              const Text(
                'Hello there! 👋',
                style: TextStyle(
                  fontSize: 29,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'What would you like to convert today?',
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 25),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(23),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF6C63FF),
                      Color(0xFF9B8CFF),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.calculate_outlined,
                      color: Colors.white,
                      size: 35,
                    ),
                    SizedBox(height: 15),
                    Text(
                      'Convert anything.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Fast, accurate and easy unit conversions.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'Choose a category',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              ...converters.map(
                (config) => CategoryCard(config: config),
              ),

              const SizedBox(height: 20),

              const Center(
                child: Text(
                  'Made with Flutter 💜',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- CATEGORY CARD ----------------

class CategoryCard extends StatelessWidget {
  final ConverterConfig config;

  const CategoryCard({
    super.key,
    required this.config,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ConverterPage(config: config),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(19),
            child: Row(
              children: [
                Container(
                  height: 58,
                  width: 58,
                  decoration: BoxDecoration(
                    color: config.color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: Icon(
                    config.icon,
                    color: config.color,
                    size: 30,
                  ),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        config.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        config.description,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 18,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------- REUSABLE CONVERTER SCREEN ----------------

class ConverterPage extends StatefulWidget {
  final ConverterConfig config;

  const ConverterPage({
    super.key,
    required this.config,
  });

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final TextEditingController controller = TextEditingController();

  late String fromUnit;
  late String toUnit;

  double? result;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fromUnit = widget.config.units[0];
    toUnit = widget.config.units[1];
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  String unitName(String unit) {
    const names = {
      'm': 'Meters',
      'km': 'Kilometers',
      'cm': 'Centimeters',
      'mm': 'Millimeters',
      'mile': 'Miles',
      'ft': 'Feet',
      'inch': 'Inches',
      'kg': 'Kilograms',
      'g': 'Grams',
      'mg': 'Milligrams',
      'lb': 'Pounds',
      'oz': 'Ounces',
      'C': 'Celsius',
      'F': 'Fahrenheit',
      'K': 'Kelvin',
    };

    return names[unit] ?? unit;
  }

  String formatResult(double value) {
    if (!value.isFinite) return 'Invalid result';

    return value.toStringAsFixed(4).replaceFirst(
      RegExp(r'\.?0+$'),
      '',
    );
  }

  void calculate() {
    final value = double.tryParse(controller.text.trim());

    setState(() {
      if (value == null || !value.isFinite) {
        result = null;
        errorMessage = 'Please enter a valid number.';
        return;
      }

      if (widget.config.type == ConverterType.temperature &&
          fromUnit == 'K' && value < 0) {
        result = null;
        errorMessage = 'Kelvin cannot be below zero.';
        return;
      }

      if (widget.config.type == ConverterType.temperature &&
          toUnit == 'K' &&
          toCelsius(value, fromUnit) < -273.15) {
        result = null;
        errorMessage = 'Temperature is below absolute zero.';
        return;
      }

      result = convertValue(
        value,
        fromUnit,
        toUnit,
        widget.config.type,
      );

      errorMessage = null;
    });
  }

  void swapUnits() {
    setState(() {
      final temp = fromUnit;
      fromUnit = toUnit;
      toUnit = temp;
    });

    calculate();
  }

  Widget unitDropdown(
    String selected,
    ValueChanged<String?> onChanged,
  ) {
    return DropdownButtonFormField<String>(
      value: selected,
      isExpanded: true,
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFFF5F6FC),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
      items: widget.config.units.map((unit) {
        return DropdownMenuItem(
          value: unit,
          child: Text('$unit - ${unitName(unit)}'),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.config.color;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.config.title} Converter',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(23),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  children: [
                    Icon(
                      widget.config.icon,
                      size: 55,
                      color: color,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      widget.config.title,
                      style: TextStyle(
                        color: color,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Enter a value and select your units',
                      style: TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'Enter value',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: controller,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                onChanged: (_) => calculate(),
                decoration: InputDecoration(
                  hintText: 'Enter a number',
                  prefixIcon: const Icon(Icons.edit_outlined),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'From',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              unitDropdown(fromUnit, (value) {
                if (value == null) return;
                setState(() => fromUnit = value);
                calculate();
              }),

              const SizedBox(height: 15),

              Center(
                child: IconButton.filled(
                  onPressed: swapUnits,
                  style: IconButton.styleFrom(
                    backgroundColor: color,
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.swap_vert_rounded),
                  iconSize: 28,
                ),
              ),

              const SizedBox(height: 15),

              const Text(
                'To',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              unitDropdown(toUnit, (value) {
                if (value == null) return;
                setState(() => toUnit = value);
                calculate();
              }),

              const SizedBox(height: 28),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'CONVERSION RESULT',
                      style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                        fontSize: 12,
                      ),
                    ),

                    const SizedBox(height: 15),

                    if (errorMessage != null)
                      Text(
                        errorMessage!,
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 15,
                        ),
                      )
                    else if (result != null)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            formatResult(result!),
                            style: TextStyle(
                              color: color,
                              fontSize: 35,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            unitName(toUnit),
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      )
                    else
                      const Text(
                        'Your result will appear here',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: FilledButton.icon(
                  onPressed: calculate,
                  style: FilledButton.styleFrom(
                    backgroundColor: color,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  icon: const Icon(Icons.calculate_outlined),
                  label: const Text(
                    'Convert Now',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}
