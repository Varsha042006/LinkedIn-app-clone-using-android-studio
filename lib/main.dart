import 'dart:math';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:share_plus/share_plus.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const LinkedInClone());
}

class LinkedInClone extends StatelessWidget {
  const LinkedInClone({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0A66C2),
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0.5,
          centerTitle: false,
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.white,
          selectedItemColor: Color(0xFF0A66C2),
          unselectedItemColor: Color(0xFF666666),
          type: BottomNavigationBarType.fixed,
          showUnselectedLabels: true,
          elevation: 8,
          selectedLabelStyle: TextStyle(fontSize: 12),
          unselectedLabelStyle: TextStyle(fontSize: 12),
        ),
      ),
      home: const LinkedInHomePage(),
    );
  }
}

class LinkedInHomePage extends StatefulWidget {
  const LinkedInHomePage({super.key});

  @override
  State<LinkedInHomePage> createState() => _LinkedInHomePageState();
}

class _LinkedInHomePageState extends State<LinkedInHomePage> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      if (_auth.currentUser == null) {
        await _auth.signInAnonymously();
      }

      await _createUserProfileIfNotExists();
      await _addDummyData();
    } catch (e) {
      print("Initialization error: $e");
    }
  }

  Future<void> _createUserProfileIfNotExists() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return;

      final ref = FirebaseFirestore.instance.collection('users').doc(user.uid);
      final snapshot = await ref.get();

      if (!snapshot.exists) {
        await ref.set({
          'uid': user.uid,
          'name': 'Varsha',
          'headline': 'Flutter Developer | Mobile App Specialist',
          'profileImage': 'https://randomuser.me/api/portraits/women/32.jpg',
          'coverImage': 'https://images.unsplash.com/photo-1497366754035-f200968a6e72?w=1600&auto=format&fit=crop',
          'connections': 450,
          'createdAt': FieldValue.serverTimestamp(),
          'email': 'varsha@example.com',
          'location': 'San Francisco, CA',
          'about': 'Passionate about building beautiful mobile applications with Flutter. Experienced in cross-platform development and Firebase integration. Always eager to learn new technologies and collaborate on innovative projects.',
          'skills': ['Flutter', 'Dart', 'Firebase', 'UI/UX Design', 'REST APIs', 'Git', 'Agile Methodology'],
          'experience': [
            {
              'title': 'Senior Flutter Developer',
              'company': 'TechCorp',
              'duration': '2020 - Present',
              'description': 'Leading mobile app development team building cross-platform applications.'
            },
            {
              'title': 'Mobile Developer',
              'company': 'StartUp Inc',
              'duration': '2018 - 2020',
              'description': 'Developed and maintained multiple mobile applications for iOS and Android.'
            }
          ],
          'education': [
            {
              'degree': 'MSc Computer Science',
              'university': 'Stanford University',
              'duration': '2016 - 2018'
            }
          ],
          'connectionsList': [],
          'pendingRequests': [],
        });
      }
    } catch (e) {
      print("Error creating profile: $e");
    }
  }

  Future<void> _addDummyData() async {
    try {
      final usersRef = FirebaseFirestore.instance.collection('users');
      final postsRef = FirebaseFirestore.instance.collection('posts');
      final messagesRef = FirebaseFirestore.instance.collection('messages');

      // Random profiles with diverse backgrounds
      final List<Map<String, dynamic>> dummyUsers = [
        {
          'uid': 'alice_j',
          'name': 'Alice Johnson',
          'headline': 'Senior UI/UX Designer at Google',
          'profileImage': 'https://randomuser.me/api/portraits/women/44.jpg',
          'coverImage': 'https://images.unsplash.com/photo-1545235617-9465d2a55698?w=1600&auto=format&fit=crop',
          'connections': 1200,
          'email': 'alice.j@google.com',
          'location': 'Mountain View, CA',
          'about': 'Designing experiences that matter. Passionate about user-centered design and creating intuitive interfaces that solve real problems. Mentor for aspiring designers.',
          'skills': ['Figma', 'UI Design', 'Prototyping', 'User Research', 'Design Systems', 'Accessibility'],
          'experience': [
            {
              'title': 'Senior UI/UX Designer',
              'company': 'Google',
              'duration': '2019 - Present',
              'description': 'Leading design for Google Workspace products'
            }
          ],
          'connectionsList': [],
          'pendingRequests': [],
        },
        {
          'uid': 'robert_c',
          'name': 'Robert Chen',
          'headline': 'Backend Engineer at Microsoft',
          'profileImage': 'https://randomuser.me/api/portraits/men/32.jpg',
          'coverImage': 'https://images.unsplash.com/photo-1451187580459-43490279c0fa?w=1600&auto=format&fit=crop',
          'connections': 850,
          'email': 'robert.c@microsoft.com',
          'location': 'Seattle, WA',
          'about': 'Building scalable backend systems with microservices architecture. Focused on performance optimization and system reliability. Open source contributor.',
          'skills': ['Node.js', 'Python', 'AWS', 'Docker', 'Kubernetes', 'Microservices', 'SQL', 'NoSQL'],
          'experience': [
            {
              'title': 'Backend Engineer',
              'company': 'Microsoft',
              'duration': '2020 - Present',
              'description': 'Developing Azure cloud services infrastructure'
            }
          ],
          'connectionsList': [],
          'pendingRequests': [],
        },
        {
          'uid': 'sarah_m',
          'name': 'Sarah Miller',
          'headline': 'Product Manager at Meta',
          'profileImage': 'https://randomuser.me/api/portraits/women/68.jpg',
          'coverImage': 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=1600&auto=format&fit=crop',
          'connections': 950,
          'email': 'sarah.m@meta.com',
          'location': 'Menlo Park, CA',
          'about': 'Driving product innovation in social tech. Passionate about building products that connect people and create meaningful interactions.',
          'skills': ['Product Strategy', 'Agile', 'Data Analysis', 'Team Leadership', 'Roadmapping', 'User Interviews'],
          'experience': [
            {
              'title': 'Product Manager',
              'company': 'Meta',
              'duration': '2021 - Present',
              'description': 'Leading product development for social features'
            }
          ],
          'connectionsList': [],
          'pendingRequests': [],
        },
        {
          'uid': 'mike_w',
          'name': 'Mike Wilson',
          'headline': 'Data Scientist at Amazon',
          'profileImage': 'https://randomuser.me/api/portraits/men/75.jpg',
          'coverImage': 'https://images.unsplash.com/photo-1555949963-aa79dcee981c?w=1600&auto=format&fit=crop',
          'connections': 750,
          'email': 'mike.w@amazon.com',
          'location': 'Seattle, WA',
          'about': 'Turning data into insights and actions. Specialized in machine learning and predictive analytics for e-commerce applications.',
          'skills': ['Python', 'Machine Learning', 'SQL', 'Data Visualization', 'TensorFlow', 'PyTorch', 'Big Data'],
          'experience': [
            {
              'title': 'Data Scientist',
              'company': 'Amazon',
              'duration': '2019 - Present',
              'description': 'Building recommendation systems for Amazon retail'
            }
          ],
          'connectionsList': [],
          'pendingRequests': [],
        },
        {
          'uid': 'emma_d',
          'name': 'Emma Davis',
          'headline': 'Frontend Developer at Netflix',
          'profileImage': 'https://randomuser.me/api/portraits/women/26.jpg',
          'coverImage': 'https://images.unsplash.com/photo-1611224923853-80b023f02d71?w=1600&auto=format&fit=crop',
          'connections': 1100,
          'email': 'emma.d@netflix.com',
          'location': 'Los Gatos, CA',
          'about': 'Creating beautiful web experiences for millions of users. Focused on performance, accessibility, and creating delightful user interfaces.',
          'skills': ['React', 'JavaScript', 'TypeScript', 'CSS', 'Next.js', 'Web Performance', 'Accessibility'],
          'experience': [
            {
              'title': 'Frontend Developer',
              'company': 'Netflix',
              'duration': '2020 - Present',
              'description': 'Building the Netflix streaming platform interface'
            }
          ],
          'connectionsList': [],
          'pendingRequests': [],
        },
        {
          'uid': 'david_k',
          'name': 'David Kim',
          'headline': 'DevOps Engineer at Spotify',
          'profileImage': 'https://randomuser.me/api/portraits/men/67.jpg',
          'coverImage': 'https://images.unsplash.com/photo-1515378791036-0648a3ef77b2?w=1600&auto=format&fit=crop',
          'connections': 680,
          'email': 'david.k@spotify.com',
          'location': 'Stockholm, Sweden',
          'about': 'Building robust CI/CD pipelines and cloud infrastructure. Passionate about automation and infrastructure as code.',
          'skills': ['AWS', 'Terraform', 'Kubernetes', 'Docker', 'CI/CD', 'Linux', 'Bash', 'Monitoring'],
          'experience': [
            {
              'title': 'DevOps Engineer',
              'company': 'Spotify',
              'duration': '2021 - Present',
              'description': 'Managing cloud infrastructure and deployment pipelines'
            }
          ],
          'connectionsList': [],
          'pendingRequests': [],
        },
        {
          'uid': 'lisa_p',
          'name': 'Lisa Park',
          'headline': 'AI Research Scientist at OpenAI',
          'profileImage': 'https://randomuser.me/api/portraits/women/33.jpg',
          'coverImage': 'https://images.unsplash.com/photo-1485827404703-89b55fcc595e?w=1600&auto=format&fit=crop',
          'connections': 920,
          'email': 'lisa.p@openai.com',
          'location': 'San Francisco, CA',
          'about': 'Researching cutting-edge AI models and their applications. Published multiple papers on natural language processing.',
          'skills': ['Deep Learning', 'NLP', 'PyTorch', 'Research', 'Mathematics', 'Python', 'Machine Learning'],
          'experience': [
            {
              'title': 'AI Research Scientist',
              'company': 'OpenAI',
              'duration': '2020 - Present',
              'description': 'Researching large language models and their applications'
            }
          ],
          'connectionsList': [],
          'pendingRequests': [],
        },
        {
          'uid': 'james_l',
          'name': 'James Lee',
          'headline': 'Cybersecurity Expert at Apple',
          'profileImage': 'https://randomuser.me/api/portraits/men/54.jpg',
          'coverImage': 'https://images.unsplash.com/photo-1550751827-4bd374c3f58b?w=1600&auto=format&fit=crop',
          'connections': 790,
          'email': 'james.l@apple.com',
          'location': 'Cupertino, CA',
          'about': 'Protecting digital assets and ensuring security compliance. Specialized in penetration testing and security architecture.',
          'skills': ['Cybersecurity', 'Penetration Testing', 'Network Security', 'Cryptography', 'Compliance', 'Risk Assessment'],
          'experience': [
            {
              'title': 'Security Engineer',
              'company': 'Apple',
              'duration': '2019 - Present',
              'description': 'Security architecture and threat analysis for Apple products'
            }
          ],
          'connectionsList': [],
          'pendingRequests': [],
        },
      ];

      final List<Map<String, dynamic>> dummyPosts = [
        {
          'uid': 'alice_j',
          'name': 'Alice Johnson',
          'headline': 'Senior UI/UX Designer at Google',
          'profileImage': 'https://randomuser.me/api/portraits/women/44.jpg',
          'content': 'Just wrapped up an amazing design sprint! 🎨\n\nWe\'ve been working on redesigning the Google Workspace interface to make it more intuitive and accessible. The new design system focuses on:\n• Better visual hierarchy\n• Improved accessibility standards\n• Faster navigation flows\n\nWhat are your thoughts on design trends for 2024? Share your insights below! 👇\n\n#UIUX #DesignThinking #Google #Accessibility',
          'image': 'https://images.unsplash.com/photo-1561070791-2526d30994b5?w=1200&auto=format&fit=crop',
          'likes': 324,
          'comments': 58,
          'shares': 42,
          'timestamp': FieldValue.serverTimestamp(),
          'hasLiked': false,
          'commentsList': [
            {'user': 'Robert Chen', 'text': 'Love the focus on accessibility! This is so important.', 'time': '2h ago', 'userId': 'robert_c'},
            {'user': 'Varsha', 'text': 'The new design looks amazing! Can\'t wait to try it out.', 'time': '1h ago', 'userId': 'current'},
          ],
        },
        {
          'uid': 'robert_c',
          'name': 'Robert Chen',
          'headline': 'Backend Engineer at Microsoft',
          'profileImage': 'https://randomuser.me/api/portraits/men/32.jpg',
          'content': 'Excited to announce that our team just launched a major update to Azure\'s cloud infrastructure! 🚀\n\nThe new system handles 10x more traffic with 50% less latency. Key improvements:\n• Microservices architecture optimized\n• Improved load balancing algorithms\n• Better caching strategies\n• Enhanced monitoring and logging\n\nThis was a massive team effort spanning 6 months. So proud of what we\'ve accomplished! 💪\n\n#CloudComputing #Azure #Backend #Microsoft',
          'image': 'https://images.unsplash.com/photo-1451187580459-43490279c0fa?w=1200&auto=format&fit=crop',
          'likes': 489,
          'comments': 76,
          'shares': 35,
          'timestamp': FieldValue.serverTimestamp(),
          'hasLiked': false,
          'commentsList': [
            {'user': 'Sarah Miller', 'text': 'Impressive performance improvement! The numbers speak for themselves.', 'time': '3h ago', 'userId': 'sarah_m'},
            {'user': 'Mike Wilson', 'text': 'Great work Robert! The scalability improvements are remarkable.', 'time': '2h ago', 'userId': 'mike_w'},
          ],
        },
        {
          'uid': 'sarah_m',
          'name': 'Sarah Miller',
          'headline': 'Product Manager at Meta',
          'profileImage': 'https://randomuser.me/api/portraits/women/68.jpg',
          'content': 'Launching a new feature that will change how users interact with our platform! 🤝\n\nAfter months of user research and testing, we\'re introducing:\n• Enhanced group collaboration tools\n• Improved content discovery algorithms\n• Real-time collaboration features\n\nThe team worked incredibly hard and I\'m so proud of what we\'ve accomplished! Special shoutout to our engineering and design teams for their dedication.\n\n#ProductLaunch #Meta #SocialMedia #Innovation',
          'image': 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=1200&auto=format&fit=crop',
          'likes': 542,
          'comments': 89,
          'shares': 67,
          'timestamp': FieldValue.serverTimestamp(),
          'hasLiked': false,
          'commentsList': [
            {'user': 'Emma Davis', 'text': 'This looks amazing Sarah! Can\'t wait to try it out.', 'time': '4h ago', 'userId': 'emma_d'},
            {'user': 'David Kim', 'text': 'Great work on the launch! The features look very promising.', 'time': '2h ago', 'userId': 'david_k'},
          ],
        },
        {
          'uid': 'mike_w',
          'name': 'Mike Wilson',
          'headline': 'Data Scientist at Amazon',
          'profileImage': 'https://randomuser.me/api/portraits/men/75.jpg',
          'content': 'Just published a paper on machine learning optimization techniques! 📊\n\nThe research shows promising results for improving model efficiency by 40% while maintaining accuracy. Key findings:\n• Novel pruning techniques for neural networks\n• Efficient training algorithms\n• Better hyperparameter optimization\n\nThis work could significantly reduce computational costs for large-scale ML models. Excited to see how this research gets applied in industry!\n\n#MachineLearning #AI #Research #Amazon #DataScience',
          'image': 'https://images.unsplash.com/photo-1555949963-aa79dcee981c?w=1200&auto=format&fit=crop',
          'likes': 287,
          'comments': 45,
          'shares': 23,
          'timestamp': FieldValue.serverTimestamp(),
          'hasLiked': false,
          'commentsList': [
            {'user': 'Lisa Park', 'text': 'Fascinating research Mike! The efficiency improvements are impressive.', 'time': '5h ago', 'userId': 'lisa_p'},
            {'user': 'Varsha', 'text': 'Congratulations on the publication! Looking forward to reading it.', 'time': '3h ago', 'userId': 'current'},
          ],
        },
        {
          'uid': 'emma_d',
          'name': 'Emma Davis',
          'headline': 'Frontend Developer at Netflix',
          'profileImage': 'https://randomuser.me/api/portraits/women/26.jpg',
          'content': 'Our new React component library is live! 🎉\n\nAfter 8 months of development, we\'ve launched a comprehensive design system that:\n• Improves development speed by 30%\n• Maintains accessibility standards (WCAG 2.1)\n• Reduces bundle size by 25%\n• Includes comprehensive documentation\n\nGreat work team! Special thanks to everyone who contributed to this massive effort. #React #Frontend #Netflix #WebDevelopment',
          'image': 'https://images.unsplash.com/photo-1551650975-87deedd944c3?w=1200&auto=format&fit=crop',
          'likes': 412,
          'comments': 68,
          'shares': 39,
          'timestamp': FieldValue.serverTimestamp(),
          'hasLiked': false,
          'commentsList': [
            {'user': 'Alice Johnson', 'text': 'The documentation looks fantastic! Great work on accessibility.', 'time': '6h ago', 'userId': 'alice_j'},
            {'user': 'James Lee', 'text': 'Impressive bundle size reduction! Performance matters.', 'time': '4h ago', 'userId': 'james_l'},
          ],
        },
        {
          'uid': 'david_k',
          'name': 'David Kim',
          'headline': 'DevOps Engineer at Spotify',
          'profileImage': 'https://randomuser.me/api/portraits/men/67.jpg',
          'content': 'Just migrated our entire Kubernetes cluster to a new version with zero downtime! ⚙️\n\nThe migration included:\n• Upgrading from v1.23 to v1.26\n• Implementing new security policies\n• Optimizing resource allocation\n• Improving monitoring coverage\n\nThe entire process took 48 hours of careful planning and execution. Proud of our team\'s coordination and expertise! #DevOps #Kubernetes #Spotify #CloudInfrastructure',
          'image': 'https://images.unsplash.com/photo-1515378791036-0648a3ef77b2?w=1200&auto=format&fit=crop',
          'likes': 198,
          'comments': 34,
          'shares': 18,
          'timestamp': FieldValue.serverTimestamp(),
          'hasLiked': false,
          'commentsList': [
            {'user': 'Robert Chen', 'text': 'Zero downtime migrations are always impressive. Great work!', 'time': '7h ago', 'userId': 'robert_c'},
          ],
        },
        {
          'uid': 'lisa_p',
          'name': 'Lisa Park',
          'headline': 'AI Research Scientist at OpenAI',
          'profileImage': 'https://randomuser.me/api/portraits/women/33.jpg',
          'content': 'Presenting our latest research on multimodal AI models at NeurIPS next week! 🧠\n\nOur paper explores how vision-language models can better understand context and improve reasoning capabilities. Key contributions:\n• Novel architecture for cross-modal understanding\n• Improved training techniques\n• Better evaluation metrics\n\nExcited to share our findings with the research community! #AIResearch #OpenAI #NeurIPS #MachineLearning',
          'image': 'https://images.unsplash.com/photo-1485827404703-89b55fcc595e?w=1200&auto=format&fit=crop',
          'likes': 356,
          'comments': 52,
          'shares': 28,
          'timestamp': FieldValue.serverTimestamp(),
          'hasLiked': false,
          'commentsList': [
            {'user': 'Mike Wilson', 'text': 'Looking forward to your presentation Lisa! The research sounds groundbreaking.', 'time': '8h ago', 'userId': 'mike_w'},
          ],
        },
        {
          'uid': 'james_l',
          'name': 'James Lee',
          'headline': 'Cybersecurity Expert at Apple',
          'profileImage': 'https://randomuser.me/api/portraits/men/54.jpg',
          'content': 'Just completed a comprehensive security audit for our new product line! 🔒\n\nKey security enhancements implemented:\n• End-to-end encryption for all user data\n• Advanced threat detection systems\n• Regular security penetration testing\n• Privacy-by-design architecture\n\nSecurity is not a feature, it\'s a fundamental requirement. Always prioritize user privacy and data protection! #Cybersecurity #Apple #Privacy #Security',
          'image': 'https://images.unsplash.com/photo-1550751827-4bd374c3f58b?w=1200&auto=format&fit=crop',
          'likes': 289,
          'comments': 41,
          'shares': 22,
          'timestamp': FieldValue.serverTimestamp(),
          'hasLiked': false,
          'commentsList': [
            {'user': 'Sarah Miller', 'text': 'Privacy by design is so important. Great work James!', 'time': '9h ago', 'userId': 'sarah_m'},
          ],
        },
      ];

      // Add dummy users
      for (var user in dummyUsers) {
        final uid = user['uid'] as String?;
        if (uid != null && uid.isNotEmpty) {
          final docRef = usersRef.doc(uid);
          if (!(await docRef.get()).exists) {
            await docRef.set(user);
          }
        }
      }

      // Check if posts exist
      final existingPosts = await postsRef.limit(1).get();
      if (existingPosts.docs.isEmpty) {
        // Add dummy posts
        for (var post in dummyPosts) {
          await postsRef.add(post);
        }
      }

      // Check if messages exist
      final existingMessages = await messagesRef.limit(1).get();
      if (existingMessages.docs.isEmpty) {
        // Add some initial messages
        await messagesRef.add({
          'conversationId': 'varsha_alice',
          'participants': ['current', 'alice_j'],
          'lastMessage': 'Hi Alice! Loved your design post.',
          'lastMessageTime': FieldValue.serverTimestamp(),
          'unread': true,
          'messages': [
            {
              'senderId': 'current',
              'senderName': 'Varsha',
              'text': 'Hi Alice! I just saw your post about the Google Workspace redesign - it looks amazing!',
              'time': DateTime.now().subtract(const Duration(hours: 2)).toIso8601String(),
            },
            {
              'senderId': 'alice_j',
              'senderName': 'Alice Johnson',
              'text': 'Thank you Varsha! I appreciate your kind words. How are things going with your Flutter projects?',
              'time': DateTime.now().subtract(const Duration(hours: 1)).toIso8601String(),
            },
          ],
        });

        await messagesRef.add({
          'conversationId': 'varsha_robert',
          'participants': ['current', 'robert_c'],
          'lastMessage': 'Thanks for the cloud infrastructure insights!',
          'lastMessageTime': FieldValue.serverTimestamp(),
          'unread': false,
          'messages': [
            {
              'senderId': 'current',
              'senderName': 'Varsha',
              'text': 'Hi Robert, your post about Azure infrastructure was very insightful!',
              'time': DateTime.now().subtract(const Duration(days: 1)).toIso8601String(),
            },
            {
              'senderId': 'robert_c',
              'senderName': 'Robert Chen',
              'text': 'Thanks Varsha! Always happy to share knowledge. Your Flutter work looks great too!',
              'time': DateTime.now().subtract(const Duration(hours: 12)).toIso8601String(),
            },
          ],
        });
      }
    } catch (e) {
      print("Error adding dummy data: $e");
    }
  }

  final List<Widget> _screens = [
    const HomeScreen(),
    const NetworkScreen(),
    const PostScreen(),
    const NotificationsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: _screens,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: Colors.grey[300]!, width: 0.5),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
              _pageController.jumpToPage(index);
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.people_outline),
              activeIcon: Icon(Icons.people),
              label: 'My Network',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.add_circle_outline),
              activeIcon: Icon(Icons.add_circle),
              label: 'Post',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.notifications_outlined),
              activeIcon: Icon(Icons.notifications),
              label: 'Notifications',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Me',
            ),
          ],
        ),
      ),
    );
  }
}

// ========== HOME SCREEN ==========
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          pinned: true,
          snap: false,
          expandedHeight: 60,
          flexibleSpace: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Colors.grey[300]!, width: 0.5)),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 12, right: 8),
                            child: Icon(Icons.search, color: Colors.grey, size: 20),
                          ),
                          Expanded(
                            child: TextField(
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: 'Search',
                                hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                                contentPadding: EdgeInsets.zero,
                              ),
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  IconButton(
                    icon: const Icon(Icons.message, color: Colors.grey),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const MessagesScreen()),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: _buildFeedSection(),
        ),
      ],
    );
  }

  Widget _buildFeedSection() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('posts')
          .orderBy('timestamp', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.all(32),
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.hasError) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Text('Error: ${snapshot.error}'),
          );
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(32),
            child: Text(
              'No posts yet. Start sharing!',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          );
        }

        final posts = snapshot.data!.docs;

        return Column(
          children: posts.map((doc) {
            final post = doc.data() as Map<String, dynamic>;
            return PostCard(post: post, postId: doc.id);
          }).toList(),
        );
      },
    );
  }
}

// ========== POST CARD ==========
class PostCard extends StatefulWidget {
  final Map<String, dynamic> post;
  final String postId;

  const PostCard({super.key, required this.post, required this.postId});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool _isLiked = false;
  int _likes = 0;
  int _comments = 0;
  int _shares = 0;
  final TextEditingController _commentController = TextEditingController();
  bool _showComments = false;

  @override
  void initState() {
    super.initState();
    _isLiked = widget.post['hasLiked'] ?? false;
    _likes = (widget.post['likes'] as int?) ?? 0;
    _comments = (widget.post['comments'] as int?) ?? 0;
    _shares = (widget.post['shares'] as int?) ?? 0;
  }

  void _toggleLike() async {
    setState(() {
      _isLiked = !_isLiked;
      _likes += _isLiked ? 1 : -1;
    });

    try {
      await FirebaseFirestore.instance
          .collection('posts')
          .doc(widget.postId)
          .update({
        'likes': _isLiked ? FieldValue.increment(1) : FieldValue.increment(-1),
        'hasLiked': _isLiked,
      });
    } catch (e) {
      setState(() {
        _isLiked = !_isLiked;
        _likes += _isLiked ? 1 : -1;
      });
    }
  }

  Future<void> _addComment() async {
    if (_commentController.text.trim().isEmpty) return;

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      final userData = userDoc.data() as Map<String, dynamic>?;
      final userName = userData?['name'] ?? 'User';
      final userId = user.uid;

      await FirebaseFirestore.instance
          .collection('posts')
          .doc(widget.postId)
          .update({
        'comments': FieldValue.increment(1),
        'commentsList': FieldValue.arrayUnion([
          {
            'user': userName,
            'text': _commentController.text.trim(),
            'time': DateTime.now().toIso8601String(),
            'userId': userId,
          }
        ]),
      });

      setState(() {
        _comments++;
        _commentController.clear();
        _showComments = true;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Comment added!')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  Future<void> _sharePost() async {
    try {
      // Get post details
      String postText = widget.post['content'].length > 100
          ? '${widget.post['content'].substring(0, 100)}...'
          : widget.post['content'];

      String shareText = 'Check out this post on LinkedIn Clone:\n\n'
          '$postText\n\n'
          'Shared from LinkedIn Clone App';

      // Share dialog
      await Share.share(
        shareText,
        subject: 'LinkedIn Clone Post',
      );

      // Update share count in Firebase
      await FirebaseFirestore.instance
          .collection('posts')
          .doc(widget.postId)
          .update({
        'shares': FieldValue.increment(1),
      });

      setState(() {
        _shares++;
      });

    } catch (e) {
      print('❌ Error sharing: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error sharing: $e')),
      );
    }
  }

  Future<void> _sendPost() async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Send Post'),
        content: const Text('Post link copied to clipboard! You can now share it anywhere.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<void> _messageUser() async {
    final postUserId = widget.post['uid'];
    final postUserName = widget.post['name'];

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatScreen(
          userId: postUserId,
          userName: postUserName,
          userProfileImage: widget.post['profileImage'],
        ),
      ),
    );
  }

  void _openCommentScreen() {
    print('💬 Comment button pressed for post: ${widget.postId}');

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CommentScreen(postId: widget.postId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Debug image URL
    print('🖼️ Image URL for ${widget.postId}: ${widget.post['image']}');

    // Check if URL is valid
    if (widget.post['image'] == null || widget.post['image'].isEmpty) {
      print('❌ Image URL is empty!');
    } else if (!widget.post['image'].startsWith('http')) {
      print('❌ Image URL is invalid format!');
    }

    final String name = widget.post['name'] as String? ?? 'Unknown';
    final String headline = widget.post['headline'] as String? ?? '';
    final String profileImage = widget.post['profileImage'] as String? ?? '';
    final String content = widget.post['content'] as String? ?? '';
    final String? image = widget.post['image'] as String?;
    final timestamp = widget.post['timestamp'];
    final List<dynamic> commentsList = widget.post['commentsList'] as List<dynamic>? ?? [];
    final String postUserId = widget.post['uid'] as String? ?? '';

    return Card(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: Colors.grey[300]!, width: 0.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundImage: NetworkImage(profileImage),
                  onBackgroundImageError: (e, stackTrace) {
                    print('Profile image load error: $e');
                  },
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        headline,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        _formatTimestamp(timestamp),
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert, size: 20, color: Colors.grey),
                  onSelected: (value) {
                    if (value == 'message') {
                      _messageUser();
                    } else if (value == 'report') {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Post reported')),
                      );
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'message',
                      child: Row(
                        children: [
                          Icon(Icons.message, size: 18),
                          SizedBox(width: 8),
                          Text('Message'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'report',
                      child: Row(
                        children: [
                          Icon(Icons.flag, size: 18, color: Colors.red),
                          SizedBox(width: 8),
                          Text('Report post', style: TextStyle(color: Colors.red)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              content,
              style: const TextStyle(fontSize: 14, height: 1.5),
            ),
            if (image != null && image.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    image,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        height: 200,
                        color: Colors.grey[200],
                        child: Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                (loadingProgress.expectedTotalBytes ?? 1)
                                : null,
                          ),
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      print('Error loading post image: $error');
                      return Container(
                        height: 200,
                        color: Colors.grey[200],
                        child: const Center(
                          child: Icon(Icons.broken_image, color: Colors.grey),
                        ),
                      );
                    },
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Color(0xFF0A66C2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.thumb_up, size: 12, color: Colors.white),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '$_likes • $_comments comments • $_shares shares',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton(
                  _isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                  _isLiked ? 'Liked' : 'Like',
                  _isLiked ? const Color(0xFF0A66C2) : Colors.grey[600]!,
                  _toggleLike,
                ),
                _buildActionButton(
                  Icons.chat_bubble_outline,
                  'Comment',
                  Colors.grey[600]!,
                  _openCommentScreen,
                ),
                _buildActionButton(
                  Icons.share_outlined,
                  'Share',
                  Colors.grey[600]!,
                  _sharePost,
                ),
                _buildActionButton(
                  Icons.send_outlined,
                  'Send',
                  Colors.grey[600]!,
                  _sendPost,
                ),
              ],
            ),

            if (_showComments)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(height: 24),
                  const Text(
                    'Comments',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),

                  ...commentsList.map((comment) {
                    final commentData = comment as Map<String, dynamic>;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 16,
                            backgroundImage: NetworkImage(widget.post['profileImage']),
                            onBackgroundImageError: (e, stackTrace) {
                              print('Comment avatar error: $e');
                            },
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  commentData['user'] ?? 'User',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  commentData['text'] ?? '',
                                  style: const TextStyle(fontSize: 13),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _formatCommentTime(commentData['time']),
                                  style: TextStyle(
                                    color: Colors.grey[500],
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),

                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _commentController,
                            decoration: InputDecoration(
                              hintText: 'Write a comment...',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            ),
                            onSubmitted: (value) => _addComment(),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: const Icon(Icons.send, color: Color(0xFF0A66C2)),
                          onPressed: _addComment,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Row(
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTimestamp(dynamic timestamp) {
    if (timestamp == null) return 'Just now';

    try {
      DateTime postTime;
      if (timestamp is Timestamp) {
        postTime = timestamp.toDate();
      } else {
        postTime = DateTime.parse(timestamp.toString());
      }

      final now = DateTime.now();
      final difference = now.difference(postTime);

      if (difference.inMinutes < 1) return 'Just now';
      if (difference.inMinutes < 60) return '${difference.inMinutes}m ago';
      if (difference.inHours < 24) return '${difference.inHours}h ago';
      if (difference.inDays < 7) return '${difference.inDays}d ago';
      return '${(difference.inDays / 7).floor()}w ago';
    } catch (e) {
      return 'Recently';
    }
  }

  String _formatCommentTime(String? time) {
    if (time == null) return 'Just now';

    try {
      final commentTime = DateTime.parse(time);
      final now = DateTime.now();
      final difference = now.difference(commentTime);

      if (difference.inMinutes < 1) return 'Just now';
      if (difference.inMinutes < 60) return '${difference.inMinutes}m ago';
      if (difference.inHours < 24) return '${difference.inHours}h ago';
      if (difference.inDays < 7) return '${difference.inDays}d ago';
      return '${(difference.inDays / 7).floor()}w ago';
    } catch (e) {
      return 'Recently';
    }
  }
}

// ========== COMMENT SCREEN ==========
class CommentScreen extends StatefulWidget {
  final String postId;

  const CommentScreen({super.key, required this.postId});

  @override
  State<CommentScreen> createState() => _CommentScreenState();
}

class _CommentScreenState extends State<CommentScreen> {
  final TextEditingController _commentController = TextEditingController();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final User? _currentUser = FirebaseAuth.instance.currentUser;
  late Stream<QuerySnapshot> _commentsStream;

  @override
  void initState() {
    super.initState();
    _commentsStream = _firestore
        .collection('posts')
        .doc(widget.postId)
        .collection('comments')
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  Future<void> _postComment() async {
    if (_commentController.text.trim().isEmpty) return;

    if (_currentUser == null) {
      print('❌ No user logged in');
      return;
    }

    try {
      // Get user data
      final userDoc = await _firestore
          .collection('users')
          .doc(_currentUser.uid)
          .get();

      final userData = userDoc.data() as Map<String, dynamic>?;

      await _firestore
          .collection('posts')
          .doc(widget.postId)
          .collection('comments')
          .add({
        'userId': _currentUser.uid,
        'userName': userData?['name'] ?? 'Anonymous',
        'userImage': userData?['profileImage'] ?? '',
        'comment': _commentController.text.trim(),
        'timestamp': FieldValue.serverTimestamp(),
        'likes': 0,
      });

      // Also update the main post comments count
      await _firestore
          .collection('posts')
          .doc(widget.postId)
          .update({
        'comments': FieldValue.increment(1),
      });

      _commentController.clear();
      print('✅ Comment posted successfully');
    } catch (e) {
      print('❌ Error posting comment: $e');
    }
  }

  Widget _buildCommentInput() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey[300]!)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _commentController,
              decoration: InputDecoration(
                hintText: 'Write a comment...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              onSubmitted: (value) => _postComment(),
            ),
          ),
          const SizedBox(width: 8),
          CircleAvatar(
            backgroundColor: const Color(0xFF0A66C2),
            child: IconButton(
              icon: const Icon(Icons.send, color: Colors.white),
              onPressed: _postComment,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Comments'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: _commentsStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text('Error: ${snapshot.error}'),
                  );
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(
                    child: Text('No comments yet. Be the first to comment!'),
                  );
                }

                final comments = snapshot.data!.docs;

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: comments.length,
                  itemBuilder: (context, index) {
                    final comment = comments[index].data() as Map<String, dynamic>;
                    return _buildCommentItem(comment);
                  },
                );
              },
            ),
          ),
          _buildCommentInput(),
        ],
      ),
    );
  }

  Widget _buildCommentItem(Map<String, dynamic> comment) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: Colors.grey[300]!, width: 0.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundImage: NetworkImage(comment['userImage'] ?? ''),
                  onBackgroundImageError: (e, stackTrace) {
                    print('Comment user image error: $e');
                  },
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        comment['userName'] ?? 'Anonymous',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        _formatCommentTime(comment['timestamp']),
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              comment['comment'] ?? '',
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.thumb_up_outlined, size: 18),
                  onPressed: () {
                    // Implement like functionality
                  },
                ),
                Text(
                  '${comment['likes'] ?? 0} likes',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatCommentTime(dynamic timestamp) {
    if (timestamp == null) return 'Just now';

    try {
      DateTime commentTime;
      if (timestamp is Timestamp) {
        commentTime = timestamp.toDate();
      } else {
        commentTime = DateTime.parse(timestamp.toString());
      }

      final now = DateTime.now();
      final difference = now.difference(commentTime);

      if (difference.inMinutes < 1) return 'Just now';
      if (difference.inMinutes < 60) return '${difference.inMinutes}m ago';
      if (difference.inHours < 24) return '${difference.inHours}h ago';
      if (difference.inDays < 7) return '${difference.inDays}d ago';
      return '${(difference.inDays / 7).floor()}w ago';
    } catch (e) {
      return 'Recently';
    }
  }
}

// ========== MESSAGES SCREEN ==========
class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: UserSearchDelegate(),
              );
            },
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('messages')
            .where('participants', arrayContains: 'current')
            .orderBy('lastMessageTime', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text('No messages yet'),
            );
          }

          final conversations = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: conversations.length,
            itemBuilder: (context, index) {
              final conversation = conversations[index].data() as Map<String, dynamic>;
              final participants = conversation['participants'] as List<dynamic>;
              final otherUserId = participants.firstWhere(
                    (id) => id != 'current',
                orElse: () => '',
              ) as String;

              return FutureBuilder<DocumentSnapshot>(
                future: FirebaseFirestore.instance.collection('users').doc(otherUserId).get(),
                builder: (context, userSnapshot) {
                  if (!userSnapshot.hasData) {
                    return const SizedBox();
                  }

                  final userData = userSnapshot.data!.data() as Map<String, dynamic>?;
                  if (userData == null) return const SizedBox();

                  return _buildMessageItem(
                    context,
                    userData['name'] ?? 'User',
                    conversation['lastMessage'] ?? '',
                    conversation['lastMessageTime'],
                    userData['profileImage'] ?? '',
                    otherUserId,
                    conversation['unread'] ?? false,
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AllUsersScreen(),
            ),
          );
        },
        backgroundColor: const Color(0xFF0A66C2),
        child: const Icon(Icons.message, color: Colors.white),
      ),
    );
  }

  Widget _buildMessageItem(BuildContext context, String name, String lastMessage, dynamic time, String profileImage, String userId, bool unread) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: Colors.grey[300]!, width: 0.5),
      ),
      child: ListTile(
        leading: CircleAvatar(
          radius: 24,
          backgroundImage: NetworkImage(profileImage),
          onBackgroundImageError: (e, stackTrace) {
            print('Message avatar error: $e');
          },
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                name,
                style: TextStyle(
                  fontWeight: unread ? FontWeight.bold : FontWeight.w600,
                ),
              ),
            ),
            if (unread)
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFF0A66C2),
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
        subtitle: Text(
          lastMessage,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Text(
          _formatMessageTime(time),
          style: TextStyle(
            color: Colors.grey[500],
            fontSize: 12,
          ),
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChatScreen(
                userId: userId,
                userName: name,
                userProfileImage: profileImage,
              ),
            ),
          );
        },
      ),
    );
  }

  String _formatMessageTime(dynamic timestamp) {
    if (timestamp == null) return 'Just now';

    try {
      DateTime messageTime;
      if (timestamp is Timestamp) {
        messageTime = timestamp.toDate();
      } else {
        messageTime = DateTime.parse(timestamp.toString());
      }

      final now = DateTime.now();
      final difference = now.difference(messageTime);

      if (difference.inMinutes < 1) return 'Just now';
      if (difference.inMinutes < 60) return '${difference.inMinutes}m';
      if (difference.inHours < 24) return '${difference.inHours}h';
      if (difference.inDays < 7) return '${difference.inDays}d';
      return '${(difference.inDays / 7).floor()}w';
    } catch (e) {
      return 'Recently';
    }
  }
}

// ========== CHAT SCREEN ==========
class ChatScreen extends StatefulWidget {
  final String userId;
  final String userName;
  final String userProfileImage;

  const ChatScreen({
    super.key,
    required this.userId,
    required this.userName,
    required this.userProfileImage,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final List<Map<String, dynamic>> _messages = [];

  @override
  void initState() {
    super.initState();
    _loadMessages();
  }

  Future<void> _loadMessages() async {
    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('messages')
          .where('participants', arrayContainsAny: ['current', widget.userId])
          .where('participants', arrayContainsAny: [widget.userId, 'current'])
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        final conversation = querySnapshot.docs.first;
        final data = conversation.data();
        setState(() {
          _messages.clear();
          _messages.addAll(List<Map<String, dynamic>>.from(data['messages'] ?? []));
        });
      }
    } catch (e) {
      print("Error loading messages: $e");
    }
  }

  Future<void> _sendMessage() async {
    if (_messageController.text.trim().isEmpty) return;

    try {
      final currentUser = _auth.currentUser;
      if (currentUser == null) return;

      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUser.uid)
          .get();

      final userData = userDoc.data() as Map<String, dynamic>?;
      final currentUserName = userData?['name'] ?? 'Varsha';

      final message = {
        'senderId': 'current',
        'senderName': currentUserName,
        'text': _messageController.text.trim(),
        'time': DateTime.now().toIso8601String(),
      };

      // Create conversation ID
      final conversationId = 'current_${widget.userId}';

      // Check if conversation exists
      final conversationRef = FirebaseFirestore.instance
          .collection('messages')
          .doc(conversationId);

      final conversationDoc = await conversationRef.get();

      if (conversationDoc.exists) {
        // Update existing conversation
        await conversationRef.update({
          'lastMessage': _messageController.text.trim(),
          'lastMessageTime': FieldValue.serverTimestamp(),
          'unread': true,
          'messages': FieldValue.arrayUnion([message]),
        });
      } else {
        // Create new conversation
        await conversationRef.set({
          'conversationId': conversationId,
          'participants': ['current', widget.userId],
          'lastMessage': _messageController.text.trim(),
          'lastMessageTime': FieldValue.serverTimestamp(),
          'unread': true,
          'messages': [message],
        });
      }

      setState(() {
        _messages.add(message);
        _messageController.clear();
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error sending message: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(widget.userProfileImage),
              onBackgroundImageError: (e, stackTrace) {
                print('Chat avatar error: $e');
              },
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.userName,
                  style: const TextStyle(fontSize: 16),
                ),
                Text(
                  'Online',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.green[600],
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.video_call),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Video call feature would be implemented here')),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.call),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Voice call feature would be implemented here')),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              reverse: true,
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages.reversed.toList()[index];
                final isMe = message['senderId'] == 'current';

                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                    children: [
                      if (!isMe)
                        CircleAvatar(
                          radius: 16,
                          backgroundImage: NetworkImage(widget.userProfileImage),
                          onBackgroundImageError: (e, stackTrace) {
                            print('Message avatar error: $e');
                          },
                        ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: isMe ? const Color(0xFF0A66C2) : Colors.grey[200],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (!isMe)
                                Text(
                                  message['senderName'] ?? 'User',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey[700],
                                    fontSize: 12,
                                  ),
                                ),
                              Text(
                                message['text'] ?? '',
                                style: TextStyle(
                                  color: isMe ? Colors.white : Colors.black,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _formatMessageTime(message['time']),
                                style: TextStyle(
                                  color: isMe ? Colors.white70 : Colors.grey[500],
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (isMe)
                        const SizedBox(width: 8),
                      if (isMe)
                        CircleAvatar(
                          radius: 16,
                          backgroundImage: const NetworkImage('https://randomuser.me/api/portraits/women/32.jpg'),
                          onBackgroundImageError: (e, stackTrace) {
                            print('Current user avatar error: $e');
                          },
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: 'Type a message...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    onSubmitted: (value) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: const Color(0xFF0A66C2),
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: _sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatMessageTime(String? time) {
    if (time == null) return 'Just now';

    try {
      final messageTime = DateTime.parse(time);
      return '${messageTime.hour.toString().padLeft(2, '0')}:${messageTime.minute.toString().padLeft(2, '0')}';
    } catch (e) {
      return 'Recently';
    }
  }
}

// ========== ALL USERS SCREEN ==========
class AllUsersScreen extends StatelessWidget {
  const AllUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Users'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .where('uid', isNotEqualTo: 'current')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text('No users found'),
            );
          }

          final users = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index].data() as Map<String, dynamic>;
              return _buildUserItem(
                context,
                user['name'] ?? 'User',
                user['headline'] ?? '',
                user['profileImage'] ?? '',
                user['uid'] ?? '',
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildUserItem(BuildContext context, String name, String headline, String profileImage, String userId) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: Colors.grey[300]!, width: 0.5),
      ),
      child: ListTile(
        leading: CircleAvatar(
          radius: 24,
          backgroundImage: NetworkImage(profileImage),
          onBackgroundImageError: (e, stackTrace) {
            print('User list avatar error: $e');
          },
        ),
        title: Text(
          name,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(headline),
        trailing: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChatScreen(
                  userId: userId,
                  userName: name,
                  userProfileImage: profileImage,
                ),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0A66C2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: const Text(
            'Message',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
        ),
        onTap: () {
          // Could navigate to user profile
        },
      ),
    );
  }
}

// ========== USER SEARCH DELEGATE ==========
class UserSearchDelegate extends SearchDelegate<String> {
  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, '');
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildSearchResults(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildSearchResults(context);
  }

  Widget _buildSearchResults(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .where('uid', isNotEqualTo: 'current')
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(
            child: Text('No users found'),
          );
        }

        final users = snapshot.data!.docs;
        final filteredUsers = users.where((userDoc) {
          final user = userDoc.data() as Map<String, dynamic>;
          final name = user['name']?.toString().toLowerCase() ?? '';
          final headline = user['headline']?.toString().toLowerCase() ?? '';
          final searchQuery = query.toLowerCase();
          return name.contains(searchQuery) || headline.contains(searchQuery);
        }).toList();

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: filteredUsers.length,
          itemBuilder: (context, index) {
            final user = filteredUsers[index].data() as Map<String, dynamic>;
            return _buildUserItem(
              context,
              user['name'] ?? 'User',
              user['headline'] ?? '',
              user['profileImage'] ?? '',
              user['uid'] ?? '',
            );
          },
        );
      },
    );
  }

  Widget _buildUserItem(BuildContext context, String name, String headline, String profileImage, String userId) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: Colors.grey[300]!, width: 0.5),
      ),
      child: ListTile(
        leading: CircleAvatar(
          radius: 24,
          backgroundImage: NetworkImage(profileImage),
          onBackgroundImageError: (e, stackTrace) {
            print('Search avatar error: $e');
          },
        ),
        title: Text(
          name,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(headline),
        trailing: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChatScreen(
                  userId: userId,
                  userName: name,
                  userProfileImage: profileImage,
                ),
              ),
            );
            close(context, '');
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0A66C2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: const Text(
            'Message',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChatScreen(
                userId: userId,
                userName: name,
                userProfileImage: profileImage,
              ),
            ),
          );
          close(context, '');
        },
      ),
    );
  }
}

// ========== NETWORK SCREEN ==========
class NetworkScreen extends StatefulWidget {
  const NetworkScreen({super.key});

  @override
  State<NetworkScreen> createState() => _NetworkScreenState();
}

class _NetworkScreenState extends State<NetworkScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final List<Map<String, dynamic>> _invitations = [
    {
      'uid': 'alice_j',
      'name': 'Alice Johnson',
      'headline': 'Senior UI/UX Designer at Google',
      'profileImage': 'https://randomuser.me/api/portraits/women/44.jpg',
      'status': 'pending',
    },
    {
      'uid': 'robert_c',
      'name': 'Robert Chen',
      'headline': 'Backend Engineer at Microsoft',
      'profileImage': 'https://randomuser.me/api/portraits/men/32.jpg',
      'status': 'pending',
    },
  ];

  final List<Map<String, dynamic>> _peopleYouMayKnow = [
    {
      'uid': 'sarah_m',
      'name': 'Sarah Miller',
      'headline': 'Product Manager at Meta',
      'profileImage': 'https://randomuser.me/api/portraits/women/68.jpg',
      'status': 'not_connected',
    },
    {
      'uid': 'mike_w',
      'name': 'Mike Wilson',
      'headline': 'Data Scientist at Amazon',
      'profileImage': 'https://randomuser.me/api/portraits/men/75.jpg',
      'status': 'not_connected',
    },
    {
      'uid': 'emma_d',
      'name': 'Emma Davis',
      'headline': 'Frontend Developer at Netflix',
      'profileImage': 'https://randomuser.me/api/portraits/women/26.jpg',
      'status': 'not_connected',
    },
    {
      'uid': 'david_k',
      'name': 'David Kim',
      'headline': 'DevOps Engineer at Spotify',
      'profileImage': 'https://randomuser.me/api/portraits/men/67.jpg',
      'status': 'not_connected',
    },
    {
      'uid': 'lisa_p',
      'name': 'Lisa Park',
      'headline': 'AI Research Scientist at OpenAI',
      'profileImage': 'https://randomuser.me/api/portraits/women/33.jpg',
      'status': 'not_connected',
    },
    {
      'uid': 'james_l',
      'name': 'James Lee',
      'headline': 'Cybersecurity Expert at Apple',
      'profileImage': 'https://randomuser.me/api/portraits/men/54.jpg',
      'status': 'not_connected',
    },
  ];

  Future<void> _handleInvitation(String uid, String action) async {
    try {
      final currentUser = _auth.currentUser;
      if (currentUser == null) return;

      final userRef = FirebaseFirestore.instance.collection('users').doc(currentUser.uid);

      if (action == 'accept') {
        await userRef.update({
          'connections': FieldValue.increment(1),
          'connectionsList': FieldValue.arrayUnion([uid]),
          'pendingRequests': FieldValue.arrayRemove([uid]),
        });

        final otherUserRef = FirebaseFirestore.instance.collection('users').doc(uid);
        await otherUserRef.update({
          'connections': FieldValue.increment(1),
          'connectionsList': FieldValue.arrayUnion([currentUser.uid]),
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Connection request accepted!')),
        );
      } else if (action == 'ignore') {
        await userRef.update({
          'pendingRequests': FieldValue.arrayRemove([uid]),
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Connection request ignored')),
        );
      }

      setState(() {
        _invitations.removeWhere((invitation) => invitation['uid'] == uid);
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  Future<void> _sendConnectionRequest(String uid) async {
    try {
      final currentUser = _auth.currentUser;
      if (currentUser == null) return;

      final otherUserRef = FirebaseFirestore.instance.collection('users').doc(uid);
      await otherUserRef.update({
        'pendingRequests': FieldValue.arrayUnion([currentUser.uid]),
      });

      setState(() {
        final index = _peopleYouMayKnow.indexWhere((person) => person['uid'] == uid);
        if (index != -1) {
          _peopleYouMayKnow[index]['status'] = 'pending';
        }
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Connection request sent!')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  Future<void> _messageUser(String uid, String name, String profileImage) async {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatScreen(
          userId: uid,
          userName: name,
          userProfileImage: profileImage,
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String actionText) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        TextButton(
          onPressed: () {},
          child: Text(
            actionText,
            style: const TextStyle(color: Color(0xFF0A66C2)),
          ),
        ),
      ],
    );
  }

  Widget _buildInvitationCard(BuildContext context, String name, String headline, String profileImage, String uid) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: Colors.grey[300]!, width: 0.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundImage: NetworkImage(profileImage),
                  onBackgroundImageError: (e, stackTrace) {
                    print('Invitation avatar error: $e');
                  },
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        headline,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _handleInvitation(uid, 'accept'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0A66C2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text('Accept'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _handleInvitation(uid, 'ignore'),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text('Ignore'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPeopleCard(BuildContext context, String name, String headline, String profileImage, String uid, String status) {
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 12),
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: Colors.grey[300]!, width: 0.5),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundImage: NetworkImage(profileImage),
                    onBackgroundImageError: (e, stackTrace) {
                      print('People card avatar error: $e');
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.more_vert, size: 18),
                    onPressed: () {},
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                name,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              Text(
                headline,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              if (status == 'pending')
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    side: const BorderSide(color: Colors.grey),
                  ),
                  child: const Text(
                    'Pending',
                    style: TextStyle(color: Colors.grey),
                  ),
                )
              else
                ElevatedButton(
                  onPressed: () => _sendConnectionRequest(uid),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0A66C2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    minimumSize: const Size(double.infinity, 36),
                  ),
                  child: const Text('Connect'),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverAppBar(
          title: Text('My Network'),
          floating: true,
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionHeader('Invitations', 'See all'),
                const SizedBox(height: 12),
                ..._invitations.map((invitation) =>
                    _buildInvitationCard(
                      context,
                      invitation['name'],
                      invitation['headline'],
                      invitation['profileImage'],
                      invitation['uid'],
                    )
                ).toList(),
                const SizedBox(height: 24),
                _buildSectionHeader('People you may know', 'See all'),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _peopleYouMayKnow.map((person) =>
                        _buildPeopleCard(
                          context,
                          person['name'],
                          person['headline'],
                          person['profileImage'],
                          person['uid'],
                          person['status'],
                        )
                    ).toList(),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ========== POST SCREEN ==========
class PostScreen extends StatelessWidget {
  const PostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Post'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Post created!')),
              );
              Navigator.pop(context);
            },
            child: const Text(
              'Post',
              style: TextStyle(color: Color(0xFF0A66C2)),
            ),
          ),
        ],
      ),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundImage: NetworkImage('https://randomuser.me/api/portraits/women/32.jpg'),
                ),
                SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Varsha',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.public, size: 14, color: Colors.grey),
                        SizedBox(width: 4),
                        Text(
                          'Anyone',
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 16),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'What do you want to talk about?',
                  hintStyle: TextStyle(fontSize: 18),
                ),
                maxLines: null,
                keyboardType: TextInputType.multiline,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.grey[300]!)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.image, color: Color(0xFF0A66C2)),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.video_camera_back, color: Color(0xFF0A66C2)),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.insert_drive_file, color: Color(0xFF0A66C2)),
                  onPressed: () {},
                ),
              ],
            ),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.more_horiz),
              label: const Text('More'),
            ),
          ],
        ),
      ),
    );
  }
}

// ========== NOTIFICATIONS SCREEN ==========
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildNotificationItem(
            'Alice Johnson commented on your post',
            '2h ago',
            'https://randomuser.me/api/portraits/women/44.jpg',
          ),
          _buildNotificationItem(
            'Robert Chen liked your post',
            '4h ago',
            'https://randomuser.me/api/portraits/men/32.jpg',
          ),
          _buildNotificationItem(
            'Sarah Miller shared your post',
            '6h ago',
            'https://randomuser.me/api/portraits/women/68.jpg',
          ),
          _buildNotificationItem(
            'New job recommendation: Senior Flutter Developer at TechCorp',
            '1d ago',
            'https://images.unsplash.com/photo-1497366754035-f200968a6e72?w=200&auto=format&fit=crop',
          ),
          _buildNotificationItem(
            'Mike Wilson sent you a connection request',
            '2d ago',
            'https://randomuser.me/api/portraits/men/75.jpg',
          ),
          _buildNotificationItem(
            'Your post has reached 500 views',
            '3d ago',
            'https://images.unsplash.com/photo-1611224923853-80b023f02d71?w=200&auto=format&fit=crop',
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem(String title, String time, String imageUrl) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: Colors.grey[300]!, width: 0.5),
      ),
      child: ListTile(
        leading: CircleAvatar(
          radius: 24,
          backgroundImage: NetworkImage(imageUrl),
          onBackgroundImageError: (e, stackTrace) {
            print('Notification avatar error: $e');
          },
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 14),
        ),
        subtitle: Text(
          time,
          style: TextStyle(color: Colors.grey[500], fontSize: 12),
        ),
        trailing: const Icon(Icons.more_vert, size: 18, color: Colors.grey),
      ),
    );
  }
}

// ========== PROFILE SCREEN ==========
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 200,
          floating: false,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            background: Image.network(
              'https://images.unsplash.com/photo-1497366754035-f200968a6e72?w=1600&auto=format&fit=crop',
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(child: CircularProgressIndicator());
              },
              errorBuilder: (context, error, stackTrace) {
                print('Error loading cover image: $error');
                return Container(
                  color: Colors.grey[200],
                  child: const Center(
                    child: Icon(Icons.broken_image, color: Colors.grey),
                  ),
                );
              },
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.more_vert, color: Colors.white),
              onPressed: () {},
            ),
          ],
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: const NetworkImage('https://randomuser.me/api/portraits/women/32.jpg'),
                      onBackgroundImageError: (e, stackTrace) {
                        print('Profile avatar error: $e');
                      },
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Varsha',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Text(
                            'Flutter Developer | Mobile App Specialist',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'San Francisco, CA • 450 connections',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0A66C2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    minimumSize: const Size(double.infinity, 40),
                  ),
                  child: const Text('Open to'),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    side: const BorderSide(color: Color(0xFF0A66C2)),
                    minimumSize: const Size(double.infinity, 40),
                  ),
                  child: const Text(
                    'Add profile section',
                    style: TextStyle(color: Color(0xFF0A66C2)),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'About',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Passionate about building beautiful mobile applications with Flutter. Experienced in cross-platform development and Firebase integration. Always eager to learn new technologies and collaborate on innovative projects.',
                  style: TextStyle(fontSize: 14, height: 1.5),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}