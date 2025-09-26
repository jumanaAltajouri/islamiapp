import 'package:flutter/material.dart';
import 'package:islamiapp/app_theme.dart';

class SebhaTab extends StatefulWidget {
  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  final List<String> azker = [
    'سبحان الله وبحمده',
    'أستغفر الله العظيم ',
    'لا إله إلا الله',
    'الحمد الله'
  ];

  int currentAzker = 0;
  int count = 0;

  void _onSebhaTap() {
    setState(() {
      count++;
      if (count >= 31) {
        count = 0;
        currentAzker = (currentAzker + 1) % azker.length; 
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 45, horizontal: 20),
      child: Column(
        children: [
          Text(
            'سَبِّحِ اسْمَ رَبِّكَ الأعلى',
            style: textTheme.headlineLarge?.copyWith(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: AppTheme.white,
            ),
          ),
          const SizedBox(height: 25),

          InkWell(
            onTap: _onSebhaTap,
            child: Column(
              children: [
                Image.asset(
                  'assets/images/endsebha.png',
                  fit: BoxFit.cover,
                ),

                Container(
                  alignment: Alignment.center,
                  height: MediaQuery.of(context).size.height * 0.4,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/sebhahand.png'),
                      fit: BoxFit.fitHeight, 
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        azker[currentAzker],
                        textAlign: TextAlign.center,
                        style: textTheme.headlineSmall?.copyWith(fontSize: 28),
                      ),
                      Text(
                        '$count',
                        style: textTheme.headlineSmall?.copyWith(fontSize: 36),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
