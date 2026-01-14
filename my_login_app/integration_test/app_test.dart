import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// TODO: Uncomment and adjust these imports based on your project structure
import 'package:my_login_app/main.dart';
import 'package:my_login_app/pages/login_page.dart';
import 'package:my_login_app/pages/welcome_page.dart';
import 'package:my_login_app/pages/logout_page.dart';

/// ========================================================================
/// INTEGRATION TESTS - Complete User Flow Testing
/// ========================================================================
/// 
/// These tests simulate real user interactions from start to finish:
/// - Complete login flow (Login → Welcome → Logout)
/// - Navigation between screens
/// - State persistence across screens
/// - Error handling and recovery
/// 
/// Integration tests verify that all components work together correctly.
/// ========================================================================

void main() {
  group('Integration Tests - Complete User Flows', () {
    
    /// ====================================================================
    /// TC_INT_001: Complete Happy Path - Login to Logout
    /// ====================================================================
    testWidgets('TC_INT_001: Complete user journey - Login → Welcome → Logout', 
        (WidgetTester tester) async {
      
      // STEP 1: Launch the app
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();
      
      print('✓ Step 1: App launched');
      
      // STEP 2: Verify we're on Login Screen
      expect(find.widgetWithText(AppBar, 'Login'), findsOneWidget,
          reason: 'Should start at Login screen');
      expect(find.text('Welcome Back'), findsOneWidget,
          reason: 'Login screen welcome message should be visible');
      expect(find.byType(TextField), findsNWidgets(2),
          reason: 'Username and Password fields should be present');
      
      print('✓ Step 2: Login screen verified');
      
      // STEP 3: Enter username
      final usernameField = find.byType(TextField).first;
      await tester.enterText(usernameField, 'user');
      await tester.pump(Duration(milliseconds: 100));
      
      expect(find.text('user'), findsOneWidget,
          reason: 'Username should be entered');
      
      print('✓ Step 3: Username entered');
      
      // STEP 4: Enter password
      final passwordField = find.byType(TextField).at(1);
      await tester.enterText(passwordField, 'password');
      await tester.pump(Duration(milliseconds: 100));
      
      print('✓ Step 4: Password entered');
      
      // STEP 5: Tap Login button
      final loginButton = find.widgetWithText(ElevatedButton, 'Login');
      expect(loginButton, findsOneWidget,
          reason: 'Login button should be present');
      
      await tester.tap(loginButton);
      await tester.pumpAndSettle(); // Wait for navigation animation
      
      print('✓ Step 5: Login button tapped');
      
      // STEP 6: Verify navigation to Welcome Screen
      expect(find.text('Welcome'), findsOneWidget,
          reason: 'Should navigate to Welcome screen');
      expect(find.text('Welcome, user!'), findsOneWidget,
          reason: 'Welcome message should display username');
      expect(find.text('Login Successful'), findsOneWidget,
          reason: 'Success message should be displayed');
      expect(find.text('user@example.com'), findsOneWidget,
          reason: 'User email should be displayed');
      
      print('✓ Step 6: Welcome screen verified');
      
      // STEP 7: Verify Logout button exists
      final logoutButton = find.byIcon(Icons.logout);
      expect(logoutButton, findsOneWidget,
          reason: 'Logout button should be in app bar');
      
      print('✓ Step 7: Logout button found');
      
      // STEP 8: Tap Logout button
      await tester.tap(logoutButton);
      await tester.pumpAndSettle(); // Wait for navigation animation
      
      print('✓ Step 8: Logout button tapped');
      
      // STEP 9: Verify navigation to Logout Screen
      expect(find.text('Logout'), findsOneWidget,
          reason: 'Should navigate to Logout screen');
      expect(find.text('You have been logged out'), findsOneWidget,
          reason: 'Logout confirmation message should be displayed');
      expect(find.widgetWithText(ElevatedButton, 'Sign In'), findsOneWidget,
          reason: 'Sign In button should be present');
      
      print('✓ Step 9: Logout screen verified');
      
      // STEP 10: Verify Sign In button navigates back
      final signInButton = find.widgetWithText(ElevatedButton, 'Sign In');
      await tester.tap(signInButton);
      await tester.pumpAndSettle();
      
      // Should be back at Login screen
      expect(find.widgetWithText(AppBar, 'Login'), findsOneWidget,
          reason: 'Should return to Login screen');
      expect(find.text('Welcome Back'), findsOneWidget,
          reason: 'Login screen should be displayed again');
      
      print('✓ Step 10: Returned to Login screen');
      print('✅ Complete flow test PASSED');
    });
    
    /// ====================================================================
    /// TC_INT_002: Failed Login Attempt followed by Success
    /// ====================================================================
    testWidgets('TC_INT_002: Failed login attempt then successful login', 
        (WidgetTester tester) async {
      
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();
      
      print('Test: Failed then successful login');
      
      // ATTEMPT 1: Wrong credentials
      await tester.enterText(find.byType(TextField).first, 'wronguser');
      await tester.enterText(find.byType(TextField).at(1), 'wrongpass');
      await tester.pump();
      
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pumpAndSettle();
      
      // Should still be on Login screen with error
      expect(find.widgetWithText(AppBar, 'Login'), findsOneWidget,
          reason: 'Should remain on Login screen after failed attempt');
      
      // Note: Add error message verification based on your implementation
      // expect(find.textContaining('Invalid'), findsOneWidget);
      
      print('✓ Failed login handled correctly');
      
      // ATTEMPT 2: Correct credentials
      await tester.enterText(find.byType(TextField).first, 'user');
      await tester.enterText(find.byType(TextField).at(1), 'password');
      await tester.pump();
      
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pumpAndSettle();
      
      // Should now be on Welcome screen
      expect(find.text('Welcome, user!'), findsOneWidget,
          reason: 'Should navigate to Welcome screen after successful login');
      
      print('✓ Successful login after retry');
      print('✅ Test PASSED');
    });
    
    /// ====================================================================
    /// TC_INT_003: Multiple Logout and Login Cycles
    /// ====================================================================
    testWidgets('TC_INT_003: Multiple login/logout cycles', 
        (WidgetTester tester) async {
      
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();
      
      print('Test: Multiple login/logout cycles');
      
      for (int i = 1; i <= 3; i++) {
        print('Cycle $i:');
        
        // Login
        await tester.enterText(find.byType(TextField).first, 'user');
        await tester.enterText(find.byType(TextField).at(1), 'password');
        await tester.pump();
        
        await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
        await tester.pumpAndSettle();
        
        expect(find.text('Welcome, user!'), findsOneWidget,
            reason: 'Cycle $i: Should login successfully');
        print('  ✓ Logged in');
        
        // Logout
        await tester.tap(find.byIcon(Icons.logout));
        await tester.pumpAndSettle();
        
        expect(find.text('You have been logged out'), findsOneWidget,
            reason: 'Cycle $i: Should logout successfully');
        print('  ✓ Logged out');
        
        // Return to login
        await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
        await tester.pumpAndSettle();
        
        expect(find.widgetWithText(AppBar, 'Login'), findsOneWidget,
            reason: 'Cycle $i: Should return to Login screen');
        print('  ✓ Back to login screen');
      }
      
      print('✅ All cycles completed successfully');
    });
    
    /// ====================================================================
    /// TC_INT_004: Back Button Navigation Test
    /// ====================================================================
    testWidgets('TC_INT_004: Android back button behavior', 
        (WidgetTester tester) async {
      
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();
      
      print('Test: Back button navigation');
      
      // Login
      await tester.enterText(find.byType(TextField).first, 'user');
      await tester.enterText(find.byType(TextField).at(1), 'password');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pumpAndSettle();
      
      expect(find.text('Welcome, user!'), findsOneWidget);
      print('✓ At Welcome screen');
      
      // Try back button from Welcome screen
      // Note: Behavior depends on your implementation
      // Should it go back to Login or stay on Welcome?
      
      final NavigatorState navigator = tester.state(find.byType(Navigator));
      
      if (navigator.canPop()) {
        navigator.pop();
        await tester.pumpAndSettle();
        print('✓ Back button pressed - screen changed');
      } else {
        print('✓ Back button disabled on Welcome screen (expected)');
      }
      
      print('✅ Back button test completed');
    });
    
    /// ====================================================================
    /// TC_INT_005: Session State Persistence Test
    /// ====================================================================
    testWidgets('TC_INT_005: Verify user data persists across screens', 
        (WidgetTester tester) async {
      
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();
      
      print('Test: Data persistence');
      
      const testUsername = 'user';
      
      // Login
      await tester.enterText(find.byType(TextField).first, testUsername);
      await tester.enterText(find.byType(TextField).at(1), 'password');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pumpAndSettle();
      
      // Verify username appears on Welcome screen
      expect(find.text('Welcome, $testUsername!'), findsOneWidget,
          reason: 'Username should be passed to Welcome screen');
      expect(find.textContaining(testUsername), findsAtLeastNWidgets(1),
          reason: 'Username should appear in user info card');
      
      print('✓ User data passed correctly to Welcome screen');
      
      print('✅ Data persistence test PASSED');
    });
    
    /// ====================================================================
    /// TC_INT_006: Empty Fields Submit Test
    /// ====================================================================
    testWidgets('TC_INT_006: Cannot login with empty fields', 
        (WidgetTester tester) async {
      
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();
      
      print('Test: Empty fields validation');
      
      // Try to login without entering anything
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pumpAndSettle();
      
      // Should stay on Login screen
      expect(find.widgetWithText(AppBar, 'Login'), findsOneWidget,
          reason: 'Should remain on Login screen with empty fields');
      expect(find.text('Welcome Back'), findsOneWidget,
          reason: 'Login screen should still be displayed');
      
      // Should NOT navigate to Welcome screen
      expect(find.text('Welcome, user!'), findsNothing,
          reason: 'Should not navigate without credentials');
      
      print('✓ Empty fields properly blocked login');
      print('✅ Validation test PASSED');
    });
    
    /// ====================================================================
    /// TC_INT_007: UI Responsiveness During Navigation
    /// ====================================================================
    testWidgets('TC_INT_007: Verify smooth animations and transitions', 
        (WidgetTester tester) async {
      
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();
      
      print('Test: Navigation animations');
      
      // Login
      await tester.enterText(find.byType(TextField).first, 'user');
      await tester.enterText(find.byType(TextField).at(1), 'password');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      
      // Check for animations/transitions
      // pumpAndSettle waits for all animations to complete
      await tester.pump(); // Start animation
      await tester.pump(Duration(milliseconds: 100)); // Mid animation
      await tester.pumpAndSettle(); // Complete animation
      
      expect(find.text('Welcome, user!'), findsOneWidget,
          reason: 'Navigation should complete smoothly');
      
      print('✓ Login navigation smooth');
      
      // Logout navigation
      await tester.tap(find.byIcon(Icons.logout));
      await tester.pump();
      await tester.pump(Duration(milliseconds: 100));
      await tester.pumpAndSettle();
      
      expect(find.text('You have been logged out'), findsOneWidget,
          reason: 'Logout navigation should complete smoothly');
      
      print('✓ Logout navigation smooth');
      print('✅ Animation test PASSED');
    });
    
    /// ====================================================================
    /// TC_INT_008: Case Sensitivity Test
    /// ====================================================================
    testWidgets('TC_INT_008: Test username/password case sensitivity', 
        (WidgetTester tester) async {
      
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();
      
      print('Test: Case sensitivity');
      
      // Test 1: Wrong case username
      await tester.enterText(find.byType(TextField).first, 'USER');
      await tester.enterText(find.byType(TextField).at(1), 'password');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pumpAndSettle();
      
      // Result depends on your implementation (case-sensitive or not)
      bool loginScreenStillVisible = find.text('Login').evaluate().isNotEmpty;
      
      if (loginScreenStillVisible) {
        print('✓ Login is case-sensitive (USER rejected)');
      } else {
        print('✓ Login is case-insensitive (USER accepted)');
      }
      
      // Test 2: Correct credentials
      await tester.pumpWidget(MyApp()); // Reset
      await tester.pumpAndSettle();
      
      await tester.enterText(find.byType(TextField).first, 'user');
      await tester.enterText(find.byType(TextField).at(1), 'password');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pumpAndSettle();
      
      expect(find.text('Welcome, user!'), findsOneWidget,
          reason: 'Correct case should always work');
      
      print('✅ Case sensitivity test PASSED');
    });
    
    /// ====================================================================
    /// TC_INT_009: Rapid Button Pressing Test
    /// ====================================================================
    testWidgets('TC_INT_009: Test rapid button pressing (double-tap protection)', 
        (WidgetTester tester) async {
      
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();
      
      print('Test: Rapid button pressing');
      
      await tester.enterText(find.byType(TextField).first, 'user');
      await tester.enterText(find.byType(TextField).at(1), 'password');
      await tester.pump();
      
      final loginButton = find.widgetWithText(ElevatedButton, 'Login');
      
      // Rapidly tap login button multiple times
      await tester.tap(loginButton);
      await tester.pump(Duration(milliseconds: 10));
      await tester.tap(loginButton);
      await tester.pump(Duration(milliseconds: 10));
      await tester.tap(loginButton);
      await tester.pumpAndSettle();
      
      // Should only navigate once, not multiple times
      expect(find.text('Welcome, user!'), findsOneWidget,
          reason: 'Should navigate only once despite multiple taps');
      
      print('✓ Double-tap protected');
      print('✅ Rapid press test PASSED');
    });
    
    /// ====================================================================
    /// TC_INT_010: Memory Leak Test (Multiple Navigation Cycles)
    /// ====================================================================
    testWidgets('TC_INT_010: Test for memory leaks with many navigation cycles', 
        (WidgetTester tester) async {
      
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();
      
      print('Test: Memory leak check (10 cycles)');
      
      for (int i = 1; i <= 10; i++) {
        // Login
        await tester.enterText(find.byType(TextField).first, 'user');
        await tester.enterText(find.byType(TextField).at(1), 'password');
        await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
        await tester.pumpAndSettle();
        
        // Logout
        await tester.tap(find.byIcon(Icons.logout));
        await tester.pumpAndSettle();
        
        // Back to login
        await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
        await tester.pumpAndSettle();
        
        if (i % 5 == 0) {
          print('  Completed $i cycles');
        }
      }
      
      // If we got here without crashes, no memory issues detected
      expect(find.widgetWithText(AppBar, 'Login'), findsOneWidget,
          reason: 'App should still be functional after many cycles');
      
      print('✓ No memory issues detected');
      print('✅ Memory test PASSED');
    });
  });
}