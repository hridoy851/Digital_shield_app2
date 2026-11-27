import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DigitalShieldApp());
}

class DigitalShieldApp extends StatelessWidget {
  const DigitalShieldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Digital Shield & Islamic Recovery',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF1B5E20),
        brightness: Brightness.light,
      ),
      home: const MainHomeScreen(),
    );
  }
}

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _selectedIndex = 0;
  bool _isShieldActive = false;

  final List> _harmsList = [
    {
      'title': 'মানসিক ফোকাস ও মনোযোগ কমে যাওয়া',
      'desc': 'অতিরিক্ত ডোপামিন উত্তেজনা মস্তিষ্কের স্বাভাবিক মনোযোগ ও পড়াশোনা/কাজের আগ্রহ কমিয়ে দেয়।',
    },
    {
      'title': 'একাকিত্ব, অপরাধবোধ ও হতাশা',
      'desc': 'ভুলের পর মানসিক অশান্তি, আত্মসম্মান কমে যাওয়া এবং নিজেকে গুটিয়ে নেওয়ার প্রবণতা তৈরি হয়।',
    },
    {
      'title': 'সম্পর্ক ও পারিবারিক দূরত্ব',
      'desc': 'বাস্তব জীবনের সম্পর্কগুলোয় আন্তরিকতা ও আবেগের ভারসাম্য নষ্ট হতে পারে।',
    },
    {
      'title': 'ইবাদতে অমনোযোগিতা ও অন্তরের অস্থিরতা',
      'desc': 'দৃষ্টি ও মনের প্রশান্তি নষ্ট হলে নামাজ, কোরআন তিলাওয়াত ও জিকিরে মন বসানো কঠিন হয়ে পড়ে।',
    },
  ];

  final List> _recoveryVideos = [
    {
      'title': '১. প্রলোভন ও ট্রিগার চেনার কৌশল',
      'summary': 'কোন সময় বা পরিস্থিতিতে দুর্বলতা আসে তা চিহ্নিত করে আগে থেকেই সতর্ক থাকা।',
      'url': 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
    },
    {
      'title': '২. অভ্যাস ভাঙার বাস্তব ধাপ',
      'summary': 'একা না থাকা, ফোন দূরে রাখা এবং ইতিবাচক রুটিন তৈরি করার কার্যকর পদ্ধতি।',
      'url': 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
    },
  ];

  final List> _islamicBayans = [
    {
      'topic': 'দৃষ্টি হেফাজতের গুরুত্ব',
      'message':
          'দৃষ্টি সংযত রাখা ঈমান ও চরিত্রের অন্যতম বড় ঢাল। চোখ ও মনকে পবিত্র রাখার চেষ্টা করলে অন্তরে প্রশান্তি আসে।',
    },
    {
      'topic': 'তওবা ও আল্লাহর রহমত',
      'message':
          'ভুল হয়ে গেলে হতাশ না হয়ে দ্রুত আল্লাহর দিকে ফিরে আসা উচিত। আন্তরিক তওবা নতুন শুরুর পথ খুলে দেয়।',
    },
    {
      'topic': 'ধৈর্য ও আত্মশুদ্ধি',
      'message':
          'খারাপ অভ্যাস ছাড়তে সময় লাগতে পারে; ধৈর্য, দোয়া ও সৎসঙ্গ মানুষের আত্মশুদ্ধিতে বড় ভূমিকা রাখে।',
    },
  ];
