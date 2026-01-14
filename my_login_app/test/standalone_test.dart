import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// ========================================================================
/// STANDALONE INTEGRATION TEST - NO APP IMPORTS NEEDED
/// ========================================================================
/// 
/// This is a simplified version that works without importing your main.dart
/// Use this to verify your test setup works correctly
/// 
/// This test uses built-in mock screens instead of your actual app
/// Once this works, you can move to the full integration_test.dart
/// ========================================================================

void main() {
  group('Standalone Integration Tests', () {
    
    testWidgets('TEST 1: Complete login flow with mock app', 
        (WidgetTester tester) async {
      
      print('\n🧪 Starting standalone integration test...');
      
      // Build our test app
      await tester.pumpWidget(
        MaterialApp(
          home: TestLoginScreen(),
        ),
      );
      await tester.pumpAndSettle();
      
      print('✓ Step 1: Test app launched');
      
      // Verify Login screen
      expect(find.widgetWithText(AppBar, 'Login'), findsOneWidget);
      expect(find.text('Welcome Back'), findsOneWidget);
      print('✓ Step 2: Login screen verified');
      
      // Enter username
      await tester.enterText(find.byType(TextField).first, 'user');
      await tester.pump();
      expect(find.text('user'), findsOneWidget);
      print('✓ Step 3: Username entered');
      
      // Enter password
      await tester.enterText(find.byType(TextField).at(1), 'password');
      await tester.pump();
      print('✓ Step 4: Password entered');
      
      // Tap login button (use specific finder to avoid ambiguity)
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pumpAndSettle();
      print('✓ Step 5: Login button tapped');
      
      // Verify Welcome screen
      expect(find.text('Welcome'), findsOneWidget);
      expect(find.text('Welcome, user!'), findsOneWidget);
      expect(find.text('Login Successful'), findsOneWidget);
      print('✓ Step 6: Welcome screen verified');
      
      // Tap logout
      await tester.tap(find.byIcon(Icons.logout));
      await tester.pumpAndSettle();
      print('✓ Step 7: Logout button tapped');
      
      // Verify Logout screen
      expect(find.text('Logout'), findsOneWidget);
      expect(find.text('You have been logged out'), findsOneWidget);
      print('✓ Step 8: Logout screen verified');
      
      // Tap Sign In button (use specific finder)
      await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
      await tester.pumpAndSettle();
      print('✓ Step 9: Sign In button tapped');
      
      // Back to Login
      expect(find.widgetWithText(AppBar, 'Login'), findsOneWidget);
      expect(find.text('Welcome Back'), findsOneWidget);
      print('✓ Step 10: Back to Login screen');
      
      print('✅ COMPLETE FLOW TEST PASSED!\n');
    });
    
    testWidgets('TEST 2: Failed login attempt', 
        (WidgetTester tester) async {
      
      print('\n🧪 Testing failed login...');
      
      await tester.pumpWidget(MaterialApp(home: TestLoginScreen()));
      await tester.pumpAndSettle();
      
      // Wrong credentials
      await tester.enterText(find.byType(TextField).first, 'wrong');
      await tester.enterText(find.byType(TextField).at(1), 'wrong');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pumpAndSettle();
      
      // Should stay on login
      expect(find.widgetWithText(AppBar, 'Login'), findsOneWidget);
      print('✓ Failed login handled correctly');
      
      // Correct credentials
      await tester.enterText(find.byType(TextField).first, 'user');
      await tester.enterText(find.byType(TextField).at(1), 'password');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pumpAndSettle();
      
      // Should navigate
      expect(find.text('Welcome, user!'), findsOneWidget);
      print('✓ Successful retry worked');
      print('✅ RETRY TEST PASSED!\n');
    });
    
    testWidgets('TEST 3: Multiple login/logout cycles', 
        (WidgetTester tester) async {
      
      print('\n🧪 Testing multiple cycles...');
      
      await tester.pumpWidget(MaterialApp(home: TestLoginScreen()));
      await tester.pumpAndSettle();
      
      for (int i = 1; i <= 3; i++) {
        // Login
        await tester.enterText(find.byType(TextField).first, 'user');
        await tester.enterText(find.byType(TextField).at(1), 'password');
        await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
        await tester.pumpAndSettle();
        
        expect(find.text('Welcome, user!'), findsOneWidget);
        
        // Logout
        await tester.tap(find.byIcon(Icons.logout));
        await tester.pumpAndSettle();
        
        expect(find.text('You have been logged out'), findsOneWidget);
        
        // Back to login (use specific finder)
        await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
        await tester.pumpAndSettle();
        
        print('✓ Cycle $i completed');
      }
      
      print('✅ MULTIPLE CYCLES TEST PASSED!\n');
    });
  });
}

// ============================================================================
// TEST MOCK SCREENS - Built into this file for standalone testing
// ============================================================================

class TestLoginScreen extends StatefulWidget {
  @override
  _TestLoginScreenState createState() => _TestLoginScreenState();
}

class _TestLoginScreenState extends State<TestLoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  void _login() {
    if (_usernameController.text == 'user' && 
        _passwordController.text == 'password') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => TestWelcomeScreen(
            username: _usernameController.text,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock, size: 64, color: Colors.blue),
            SizedBox(height: 16),
            Text('Welcome Back', 
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 32),
            TextField(
              controller: _usernameController,
              decoration: InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              decoration: InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
              ),
              obscureText: true,
            ),
            SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _login,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.all(16),
                  backgroundColor: Colors.blue,
                ),
                child: Text('Login', style: TextStyle(fontSize: 18)),
              ),
            ),
            SizedBox(height: 24),
            Text('Demo Credentials:', 
                style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Username: user'),
            Text('Password: password'),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}

class TestWelcomeScreen extends StatelessWidget {
  final String username;

  const TestWelcomeScreen({Key? key, required this.username}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome'),
        backgroundColor: Colors.green,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => TestLogoutScreen()),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 80),
              SizedBox(height: 24),
              Text(
                'Welcome, $username!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              SizedBox(height: 32),
              Card(
                elevation: 4,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        'Login Successful',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          Icon(Icons.person, color: Colors.grey),
                          SizedBox(width: 8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Username',
                                  style: TextStyle(color: Colors.grey)),
                              Text(username,
                                  style: TextStyle(fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          Icon(Icons.email, color: Colors.grey),
                          SizedBox(width: 8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Email',
                                  style: TextStyle(color: Colors.grey)),
                              Text('user@example.com',
                                  style: TextStyle(fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24),
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('🎉', style: TextStyle(fontSize: 20)),
                    SizedBox(width: 8),
                    Text('You have successfully logged in to the app!'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TestLogoutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Logout'),
        backgroundColor: Colors.red,
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.logout, color: Colors.red, size: 64),
              ),
              SizedBox(height: 24),
              Text(
                'You have been logged out',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
              Text(
                'You have successfully logged out of your account. '
                'To access your account again, please sign in.',
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => TestLoginScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.all(16),
                    backgroundColor: Colors.blue,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.login),
                      SizedBox(width: 8),
                      Text('Sign In', style: TextStyle(fontSize: 18)),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16),
              TextButton(
                onPressed: () {},
                child: Text(
                  "Don't have an account? Create one",
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}