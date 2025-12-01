// lib/main.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// NOTE: This file is a UI-only prototype. No backend / DB.
// Replace sample image URLs with local assets if you prefer.

void main() {
  runApp(EBarangayApp());
}

class EBarangayApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-Barangay Connect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: AppColors.offWhite,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryGreen),
      ),
      home: SplashScreen(),
      routes: {
        '/login': (_) => LoginScreen(),
        '/home': (_) => HomeScreen(),
        '/announcements': (_) => AnnouncementsScreen(),
        '/documents': (_) => DocumentRequestScreen(),
        '/complaint': (_) => ComplaintScreen(),
        '/notifications': (_) => NotificationsScreen(),
        '/profile': (_) => ProfileScreen(),
      },
    );
  }
}

/// Color palette (flat colors only)
class AppColors {
  static const primaryGreen = Color(0xFF2E7D32);
  static const lightGreen = Color(0xFFA5D6A7);
  static const primaryBrown = Color(0xFF5D4037);
  static const lightBrown = Color(0xFF8D6E63);
  static const white = Color(0xFFFFFFFF);
  static const offWhite = Color(0xFFF5F5F5);
  static const softGray = Color(0xFFF0F0F0);
  static const alertRed = Color(0xFFD32F2F);
  static const successGreen = Color(0xFF388E3C);
  static const grayText = Color(0xFF757575);
}

/// ---- Splash ----
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 900), () {
      Navigator.of(context).pushReplacementNamed('/login');
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                color: AppColors.primaryGreen,
                borderRadius: BorderRadius.circular(18),
              ),
              alignment: Alignment.center,
              child: Text(
                'E-Barangay\nConnect',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            SizedBox(height: 18),
            Text('Barangay Toril, Davao City',
                style: TextStyle(color: AppColors.grayText)),
          ],
        ),
      ),
    );
  }
}

/// ---- LOGIN / SIGNUP ----
class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}
class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _mobileCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  bool _isSigningUp = false;

  void _submit() {
    if (_isSigningUp) {
      if (_formKey.currentState?.validate() ?? false) {
        // For prototype: store name in memory via simple shared state
        ResidentData.instance.name = _nameCtrl.text.trim();
        ResidentData.instance.mobile = _mobileCtrl.text.trim();
        ResidentData.instance.address = _addressCtrl.text.trim();
        Navigator.of(context).pushReplacementNamed('/home');
      }
    } else {
      // login (prototype) - just require non-empty
      if (_mobileCtrl.text.trim().isNotEmpty &&
          _passwordCtrl.text.trim().isNotEmpty) {
        ResidentData.instance.name = _nameCtrl.text.trim().isEmpty
            ? 'Resident'
            : _nameCtrl.text.trim();
        Navigator.of(context).pushReplacementNamed('/home');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Please enter mobile and password')),
        );
      }
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _mobileCtrl.dispose();
    _addressCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final header = Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 18),
      color: AppColors.primaryBrown,
      child: Column(
        children: [
          Text(
            'E-Barangay Connect',
            style: TextStyle(
                color: AppColors.white, fontSize: 20, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 6),
          Text(
            'Barangay Toril, Davao City',
            style: TextStyle(color: AppColors.white, fontSize: 12),
          )
        ],
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            header,
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 18, vertical: 20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      SizedBox(height: 6),
                      ToggleButtons(
                        isSelected: [_isSigningUp, !_isSigningUp],
                        onPressed: (i) {
                          setState(() => _isSigningUp = (i == 0));
                        },
                        borderRadius: BorderRadius.circular(10),
                        selectedColor: AppColors.white,
                        fillColor: AppColors.primaryGreen,
                        color: AppColors.primaryBrown,
                        children: [
                          Padding(
                              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 😎,
                              child: Text('Create Account')),
                          Padding(
                              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 😎,
                              child: Text('Login')),
                        ],
                      ),
                      SizedBox(height: 18),
                      if (_isSigningUp)
                        TextFormField(
                          controller: _nameCtrl,
                          decoration: _inputDecoration('Full name'),
                          validator: (v) =>
                              (v == null || v.trim().isEmpty) ? 'Required' : null,
                        ),
                      SizedBox(height: 12),
                      TextFormField(
                        controller: _mobileCtrl,
                        decoration: _inputDecoration('Mobile number'),
                        keyboardType: TextInputType.phone,
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'Required' : null,
                      ),
                      SizedBox(height: 12),
                      if (_isSigningUp)
                        TextFormField(
                          controller: _addressCtrl,
                          decoration: _inputDecoration('Address / Purok'),
                          validator: (v) =>
                              (v == null || v.trim().isEmpty) ? 'Required' : null,
                        ),
                      SizedBox(height: 12),
                      TextFormField(
                        controller: _passwordCtrl,
                        decoration: _inputDecoration('Password'),
                        obscureText: true,
                        validator: (v) =>
                            (v == null || v.length < 6) ? 'Min 6 chars' : null,
                      ),
                      SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _submit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryGreen,
                            padding: EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                          child: Text(
                            _isSigningUp ? 'Create Account' : 'Login',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      TextButton(
                        onPressed: () {
                          // guest access
                          ResidentData.instance.name = 'Guest';
                          Navigator.of(context).pushReplacementNamed('/home');
                        },
                        child: Text('Continue as Guest',
                            style: TextStyle(color: AppColors.primaryBrown)),
                      ),
                      SizedBox(height: 18),
                      Text(
                        'This prototype only simulates account creation — no backend required.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.grayText),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: AppColors.white,
      contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColors.lightBrown, width: 1.3),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColors.lightBrown, width: 1.3),
      ),
    );
  }
}

/// ---- Resident Data (singleton for prototype) ----
class ResidentData {
  String name = 'Resident';
  String mobile = '';
  String address = '';
  static final ResidentData instance = ResidentData._internal();
  ResidentData._internal();
}

/// ---- Home Screen ----
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final greeting = 'Good day, ${ResidentData.instance.name}!';
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryBrown,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('E-Barangay Connect', style: TextStyle(fontSize: 18)),
            Text('Barangay Toril, Davao City',
                style: TextStyle(fontSize: 11, color: Colors.white70)),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications, color: AppColors.white),
            onPressed: () => Navigator.pushNamed(context, '/notifications'),
            tooltip: 'Notifications',
          ),
          IconButton(
            icon: Icon(Icons.person, color: AppColors.white),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
            tooltip: 'Profile',
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(greeting,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryBrown)),
              SizedBox(height: 12),
              Expanded(
                child: ListView(
                  children: [
                    // Latest announcement preview
                    _latestAnnouncementPreview(context),
                    SizedBox(height: 14),
                    // Menu cards
                    _menuButton(
                        context, 'ANNOUNCEMENTS', AppColors.primaryGreen, () {
                      Navigator.pushNamed(context, '/announcements');
                    }),
                    SizedBox(height: 12),
                    _menuButton(context, 'REQUEST DOCUMENT', AppColors.white,
                        () {
                      Navigator.pushNamed(context, '/documents');
                    }),
                    SizedBox(height: 12),
                    _menuButton(context, 'FILE COMPLAINT / INQUIRY',
                        AppColors.white, () {
                      Navigator.pushNamed(context, '/complaint');
                    }),
                    SizedBox(height: 12),
                    _menuButton(context, 'NOTIFICATIONS', AppColors.lightGreen,
                        () {
                      Navigator.pushNamed(context, '/notifications');
                    }),
                    SizedBox(height: 12),
                    _menuButton(context, 'MY PROFILE', AppColors.white, () {
                      Navigator.pushNamed(context, '/profile');
                    }),
                    SizedBox(height: 18),
                    Text('Barangay Message',
                        style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryBrown)),
                    SizedBox(height: 😎,
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.lightBrown),
                      ),
                      child: Text(
                        'Stay informed. Fill up requests online first so you only need to visit the barangay hall when your document is ready for dry seal.',
                        style: TextStyle(color: AppColors.grayText),
                      ),
                    ),
                    SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menuButton(
      BuildContext context, String label, Color bg, VoidCallback onTap) {
    final bool isColored = bg != AppColors.white;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 68,
        decoration: BoxDecoration(
          color: isColored ? bg : AppColors.white,
          border: Border.all(color: AppColors.primaryBrown, width: 1.4),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 8,
                offset: Offset(0, 3))
          ],
        ),
        alignment: Alignment.center,
        child: Text(label,
            style: TextStyle(
              color: isColored ? AppColors.white : AppColors.primaryBrown,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            )),
      ),
    );
  }

  Widget _latestAnnouncementPreview(BuildContext context) {
    final sample = Announcement.samples.first;
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => AnnouncementDetailScreen(announcement: sample)));
      },
      child: Container(
        height: 170,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.lightBrown),
        ),
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(12)),
                      child: Image.network(
                        sample.imageUrl,
                        fit: BoxFit.cover,
                        loadingBuilder: (c, w, e) {
                          if (e == null) return w;
                          return Container(color: AppColors.softGray);
                        },
                        errorBuilder: (, _, _) =>
                            Container(color: AppColors.softGray),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 12,
                    bottom: 10,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.primaryBrown,
                        borderRadius: BorderRadius.circular(😎,
                      ),
                      child: Text('ANNOUNCEMENT',
                          style: TextStyle(
                              color: AppColors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 12)),
                    ),
                  )
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(12),
              alignment: Alignment.centerLeft,
              child: Text(sample.title,
                  style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryBrown)),
            )
          ],
        ),
      ),
    );
  }
}

/// ---- Announcements (feed) ----
class Announcement {
  final String id;
  final String title;
  final String body;
  final String imageUrl;
  final DateTime date;
  final List<Comment> comments;

  Announcement({
    required this.id,
    required this.title,
    required this.body,
    required this.imageUrl,
    required this.date,
    this.comments = const [],
  });

  static List<Announcement> samples = [
    Announcement(
      id: 'a1',
      title: 'Barangay Clean-Up Drive',
      body:
          'Join us this Saturday at 6:00AM for a community clean-up. Bring gloves and a water bottle. Meeting point: Barangay Hall.',
      imageUrl:
          'https://images.unsplash.com/photo-1517832207067-4db24a2ae47c?auto=format&fit=crop&w=900&q=60',
      date: DateTime.now().subtract(Duration(days: 0)),
      comments: [
        Comment(author: 'Ana', message: 'I will join!', date: DateTime.now()),
        Comment(author: 'Jun', message: 'Where do we park?', date: DateTime.now())
      ],
    ),
    Announcement(
      id: 'a2',
      title: 'Water Safety Advisory',
      body:
          'Please boil your drinking water tonight due to maintenance on the water line. Advisory will be lifted after inspection.',
      imageUrl:
          'https://images.unsplash.com/photo-1506377247377-2a5b3b417ebb?auto=format&fit=crop&w=900&q=60',
      date: DateTime.now().subtract(Duration(days: 2)),
      comments: [Comment(author: 'Liza', message: 'Thanks for the heads-up', date: DateTime.now())],
    ),
    Announcement(
      id: 'a3',
      title: 'Vaccination Schedule',
      body:
          'Free vaccination at Barangay Hall this Friday from 8AM to 12NN. Bring IDs and vaccination cards where applicable.',
      imageUrl:
          'https://images.unsplash.com/photo-1584467735873-7aa6f7b5c1a3?auto=format&fit=crop&w=900&q=60',
      date: DateTime.now().subtract(Duration(days: 6)),
    ),
  ];
}

/// Comment model
class Comment {
  final String author;
  final String message;
  final DateTime date;
  Comment({required this.author, required this.message, required this.date});
}

/// AnnouncementsScreen
class AnnouncementsScreen extends StatefulWidget {
  @override
  _AnnouncementsScreenState createState() => _AnnouncementsScreenState();
}
class _AnnouncementsScreenState extends State<AnnouncementsScreen> {
  List<Announcement> announcements = Announcement.samples;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Announcements'),
        backgroundColor: AppColors.primaryBrown,
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(14),
        itemBuilder: (context, i) {
          final a = announcements[i];
          return GestureDetector(
            onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => AnnouncementDetailScreen(announcement: a))),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.lightBrown),
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                    child: Image.network(
                      a.imageUrl,
                      height: 140,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      loadingBuilder: (c, w, e) {
                        if (e == null) return w;
                        return Container(height: 140, color: AppColors.softGray);
                      },
                      errorBuilder: (, _, _) =>
                          Container(height: 140, color: AppColors.softGray),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(a.title,
                            style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: AppColors.primaryBrown)),
                        SizedBox(height: 6),
                        Text(
                          a.body,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: AppColors.grayText),
                        ),
                        SizedBox(height: 😎,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(DateFormat.yMMMd().format(a.date),
                                style: TextStyle(color: AppColors.grayText)),
                            Text('${a.comments.length} comments',
                                style: TextStyle(color: AppColors.grayText))
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
        separatorBuilder: (, _) => SizedBox(height: 12),
        itemCount: announcements.length,
      ),
    );
  }
}

/// AnnouncementDetailScreen with comment posting (in-memory)
class AnnouncementDetailScreen extends StatefulWidget {
  final Announcement announcement;
  AnnouncementDetailScreen({required this.announcement});

  @override
  _AnnouncementDetailScreenState createState() =>
      _AnnouncementDetailScreenState();
}
class _AnnouncementDetailScreenState extends State<AnnouncementDetailScreen> {
  final _commentCtrl = TextEditingController();

  void _postComment() {
    final text = _commentCtrl.text.trim();
    if (text.isEmpty) return;
    setState(() {
      widget.announcement.comments.add(Comment(
          author: ResidentData.instance.name.isEmpty
              ? 'Resident'
              : ResidentData.instance.name,
          message: text,
          date: DateTime.now()));
      _commentCtrl.clear();
    });
  }

  @override
  void dispose() {
    _commentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.announcement;
    return Scaffold(
      appBar: AppBar(
        title: Text('Announcement'),
        backgroundColor: AppColors.primaryBrown,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(14),
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    a.imageUrl,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (, _, _) =>
                        Container(height: 200, color: AppColors.softGray),
                  ),
                ),
                SizedBox(height: 12),
                Text(a.title,
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryBrown)),
                SizedBox(height: 😎,
                Text(DateFormat.yMMMd().format(a.date),
                    style: TextStyle(color: AppColors.grayText)),
                SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    border: Border.all(color: AppColors.lightBrown),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(a.body, style: TextStyle(color: AppColors.grayText)),
                ),
                SizedBox(height: 18),
                Text('Comments (${a.comments.length})',
                    style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryBrown)),
                SizedBox(height: 😎,
                for (var c in a.comments)
                  Container(
                    margin: EdgeInsets.only(bottom: 😎,
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        color: AppColors.white,
                        border: Border.all(color: AppColors.lightBrown),
                        borderRadius: BorderRadius.circular(10)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${c.author} • ${DateFormat('MMM d, h:mma').format(c.date)}',
                            style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: AppColors.primaryBrown,
                                fontSize: 12)),
                        SizedBox(height: 6),
                        Text(c.message),
                      ],
                    ),
                  ),
                SizedBox(height: 80),
              ],
            ),
          ),
          // comment input
          Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              border: Border(top: BorderSide(color: AppColors.lightBrown)),
            ),
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _commentCtrl,
                    decoration: InputDecoration(
                        hintText: 'Write your comment...',
                        filled: true,
                        fillColor: AppColors.offWhite,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(😎,
                            borderSide: BorderSide(color: AppColors.lightBrown))),
                  ),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _postComment,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryGreen,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  child: Text('POST'),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

/// ---- Document Request Screen ----
class DocumentRequestScreen extends StatefulWidget {
  @override
  _DocumentRequestScreenState createState() => _DocumentRequestScreenState();
}
class _DocumentRequestScreenState extends State<DocumentRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  String _docType = 'Barangay Clearance';
  final _name = TextEditingController(text: ResidentData.instance.name);
  final _address = TextEditingController(text: ResidentData.instance.address);
  final _contact = TextEditingController(text: ResidentData.instance.mobile);
  final _purpose = TextEditingController();

  final List<String> docs = [
    'Barangay Clearance',
    'Certificate of Residency',
    'Certificate of Indigency',
    'Barangay ID',
    'Business Clearance'
  ];

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      final now = DateTime.now();
      showDialog(
          context: context,
          builder: (c) => AlertDialog(
                title: Text('Request Submitted'),
                content: Text(
                    'Your request for $_docType has been recorded. You will be notified when it is ready for pickup. (${DateFormat.yMMMd().format(now)})'),
                actions: [
                  TextButton(
                      onPressed: () {
                        Navigator.of(c).pop();
                        Navigator.of(context).pop();
                      },
                      child: Text('OK'))
                ],
              ));
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _address.dispose();
    _contact.dispose();
    _purpose.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Request Document'),
        backgroundColor: AppColors.primaryBrown,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(14),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.lightBrown),
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    DropdownButtonFormField<String>(
                      value: _docType,
                      items: docs.map((d) => DropdownMenuItem(
                        value: d,
                        child: Text(d),
                      )).toList(),
                      onChanged: (v) => setState(() => _docType = v ?? docs.first),
                      decoration: InputDecoration(
                        labelText: 'Document Type',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(😎,
                          borderSide: BorderSide(color: AppColors.lightBrown),
                        ),
                        filled: true,
                        fillColor: AppColors.offWhite,
                      ),
                    ),
                    SizedBox(height: 12),
                    TextFormField(
                      controller: _name,
                      decoration: InputDecoration(
                        labelText: 'Full Name',
                        filled: true,
                        fillColor: AppColors.white,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(😎,
                            borderSide: BorderSide(color: AppColors.lightBrown)),
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                    ),
                    SizedBox(height: 12),
                    TextFormField(
                      controller: _address,
                      decoration: InputDecoration(
                        labelText: 'Address / Purok',
                        filled: true,
                        fillColor: AppColors.white,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(😎,
                            borderSide: BorderSide(color: AppColors.lightBrown)),
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                    ),
                    SizedBox(height: 12),
                    TextFormField(
                      controller: _contact,
                      decoration: InputDecoration(
                        labelText: 'Contact Number',
                        filled: true,
                        fillColor: AppColors.white,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(😎,
                            borderSide: BorderSide(color: AppColors.lightBrown)),
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                    ),
                    SizedBox(height: 12),
                    TextFormField(
                      controller: _purpose,
                      decoration: InputDecoration(
                        labelText: 'Purpose',
                        filled: true,
                        fillColor: AppColors.offWhite,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(😎,
                            borderSide: BorderSide(color: AppColors.lightBrown)),
                      ),
                      maxLines: 2,
                    ),
                    SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _submit,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryGreen,
                              padding: EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                            ),
                            child: Text('Submit Request'),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
            SizedBox(height: 18),
            Text(
              'Note: You will still need to go to the barangay hall for physical dry seal and pickup when notified.',
              style: TextStyle(color: AppColors.grayText),
            )
          ],
        ),
      ),
    );
  }
}

/// ---- Complaint / Concern Screen (with photo attach simulation) ----
class ComplaintScreen extends StatefulWidget {
  @override
  _ComplaintScreenState createState() => _ComplaintScreenState();
}
class _ComplaintScreenState extends State<ComplaintScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController(text: ResidentData.instance.name);
  final _address = TextEditingController(text: ResidentData.instance.address);
  final _message = TextEditingController();
  String _category = 'Garbage / Drainage';
  List<String> _attached = [];

  final List<String> _categories = [
    'Noise Complaint',
    'Garbage / Drainage',
    'Road Damage',
    'Water Supply',
    'Domestic / Neighbor Dispute',
    'Other',
  ];

  // sample images to simulate picking a photo (replace with local assets if you want)
  final List<String> sampleImages = [
    'https://images.unsplash.com/photo-1542367597-2a8e5e5f4f5e?auto=format&fit=crop&w=800&q=60',
    'https://images.unsplash.com/photo-1509395176047-4a66953fd231?auto=format&fit=crop&w=800&q=60',
    'https://images.unsplash.com/photo-1496307042754-b4aa456c4a2d?auto=format&fit=crop&w=800&q=60',
  ];

  void _attachPhoto() async {
    // For prototype: show bottom sheet to choose sample image
    final chosen = await showModalBottomSheet<String>(
        context: context,
        builder: (ctx) => Container(
              padding: EdgeInsets.all(12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Attach Photo (sample)', style: TextStyle(fontWeight: FontWeight.w700)),
                  SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: sampleImages
                        .map((url) => GestureDetector(
                              onTap: () => Navigator.of(ctx).pop(url),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(😎,
                                child: Image.network(url, width: 100, height: 80, fit: BoxFit.cover),
                              ),
                            ))
                        .toList(),
                  ),
                  SizedBox(height: 12),
                ],
              ),
            ));
    if (chosen != null) {
      setState(() {
        _attached.add(chosen);
      });
    }
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      // create fake tracking id
      final id = 'CMP-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
      showDialog(
          context: context,
          builder: (c) => AlertDialog(
                title: Text('Complaint Submitted'),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Your complaint has been recorded.'),
                    SizedBox(height: 6),
                    Text('Tracking No: $id', style: TextStyle(fontWeight: FontWeight.w700)),
                  ],
                ),
                actions: [
                  TextButton(
                      onPressed: () {
                        Navigator.of(c).pop();
                        Navigator.of(context).pop();
                      },
                      child: Text('OK'))
                ],
              ));
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _address.dispose();
    _message.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('File Complaint / Inquiry'),
        backgroundColor: AppColors.primaryBrown,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(14),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.lightBrown)),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    DropdownButtonFormField<String>(
                      value: _category,
                      items: _categories
                          .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                          .toList(),
                      onChanged: (v) => setState(() => _category = v ?? _categories.first),
                      decoration: InputDecoration(
                        labelText: 'Category',
                        filled: true,
                        fillColor: AppColors.offWhite,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                    ),
                    SizedBox(height: 12),
                    TextFormField(
                      controller: _name,
                      decoration: InputDecoration(labelText: 'Your Name', filled: true, fillColor: AppColors.white),
                      validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                    ),
                    SizedBox(height: 12),
                    TextFormField(
                      controller: _address,
                      decoration: InputDecoration(labelText: 'Address / Purok', filled: true, fillColor: AppColors.white),
                      validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                    ),
                    SizedBox(height: 12),
                    TextFormField(
                      controller: _message,
                      decoration: InputDecoration(labelText: 'Description', filled: true, fillColor: AppColors.offWhite),
                      maxLines: 4,
                      validator: (v) => (v == null || v.trim().isEmpty) ? 'Please describe the issue' : null,
                    ),
                    SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Attached Photos', style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                    SizedBox(height: 😎,
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        ..._attached.map((url) => Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(😎,
                                  child: Image.network(url, width: 100, height: 80, fit: BoxFit.cover),
                                ),
                                Positioned(
                                  right: 2,
                                  top: 2,
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _attached.remove(url);
                                      });
                                    },
                                    child: Container(
                                      padding: EdgeInsets.all(4),
                                      decoration: BoxDecoration(
                                        color: AppColors.primaryBrown,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Icon(Icons.close, color: AppColors.white, size: 14),
                                    ),
                                  ),
                                ),
                              ],
                            )),
                        GestureDetector(
                          onTap: _attachPhoto,
                          child: Container(
                            width: 100,
                            height: 80,
                            decoration: BoxDecoration(
                                color: AppColors.offWhite,
                                borderRadius: BorderRadius.circular(😎,
                                border: Border.all(color: AppColors.lightBrown)),
                            child: Center(child: Text('Attach', style: TextStyle(color: AppColors.primaryBrown))),
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                            child: ElevatedButton(
                          onPressed: _submit,
                          style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryGreen,
                              padding: EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                          child: Text('Submit Complaint'),
                        ))
                      ],
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ---- Notifications ----
class NotificationsScreen extends StatefulWidget {
  @override
  _NotificationsScreenState createState() => _NotificationsScreenState();
}
class _NotificationsScreenState extends State<NotificationsScreen> {
  List<Map<String, dynamic>> notes = [
    {
      'title': 'Barangay Clearance Ready',
      'desc': 'Your Barangay Clearance requested on Nov 18 is ready for pickup.',
      'date': DateTime.now().subtract(Duration(hours: 5)),
      'type': 'info'
    },
    {
      'title': 'Water Advisory',
      'desc': 'Boil your water tonight due to maintenance on the line.',
      'date': DateTime.now().subtract(Duration(days: 1)),
      'type': 'alert'
    },
    {
      'title': 'Announcement Posted',
      'desc': 'New announcement: Clean-up drive this Saturday.',
      'date': DateTime.now().subtract(Duration(days: 3)),
      'type': 'info'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notifications'),
        backgroundColor: AppColors.primaryBrown,
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(14),
        itemCount: notes.length,
        separatorBuilder: (, _) => SizedBox(height: 12),
        itemBuilder: (c, i) {
          final n = notes[i];
          Color tagColor = n['type'] == 'alert' ? AppColors.alertRed : AppColors.successGreen;
          return Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.lightBrown),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 10,
                  height: 50,
                  decoration: BoxDecoration(
                    color: tagColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(n['title'], style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.primaryBrown)),
                    SizedBox(height: 6),
                    Text(n['desc'], style: TextStyle(color: AppColors.grayText)),
                    SizedBox(height: 😎,
                    Text(DateFormat.yMMMd().add_jm().format(n['date']), style: TextStyle(color: AppColors.grayText, fontSize: 12))
                  ],
                ))
              ],
            ),
          );
        },
      ),
    );
  }
}

/// ---- Profile ----
class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final name = ResidentData.instance.name;
    final address = ResidentData.instance.address.isEmpty ? 'Purok 1, Barangay Toril' : ResidentData.instance.address;
    final mobile = ResidentData.instance.mobile.isEmpty ? '09xx-xxxx-xxxx' : ResidentData.instance.mobile;

    return Scaffold(
      appBar: AppBar(
        title: Text('My Profile'),
        backgroundColor: AppColors.primaryBrown,
      ),
      body: Padding(
        padding: EdgeInsets.all(14),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.lightBrown),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.primaryBrown)),
                  SizedBox(height: 6),
                  Text(address, style: TextStyle(color: AppColors.grayText)),
                  SizedBox(height: 6),
                  Text(mobile, style: TextStyle(color: AppColors.grayText)),
                ],
              ),
            ),
            SizedBox(height: 12),
            _infoTile('Submitted Requests', '3'),
            SizedBox(height: 😎,
            _infoTile('Complaint History', '2'),
            SizedBox(height: 😎,
            _infoTile('Resident ID Status', 'Not issued'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pushReplacementNamed('/login'),
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryGreen, padding: EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
              child: SizedBox(width: double.infinity, child: Center(child: Text('Log Out', style: TextStyle(fontWeight: FontWeight.w700)))),
            )
          ],
        ),
      ),
    );
  }

  Widget _infoTile(String title, String value) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.lightBrown),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(title, style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.primaryBrown)), Text(value)],
      ),
    );
  }
}