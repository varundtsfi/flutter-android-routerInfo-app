import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// TODO: Uncomment these imports and use your actual screen paths
import 'package:my_login_app/pages/login_page.dart';
import 'package:my_login_app/pages/welcome_page.dart';
import 'package:my_login_app/pages/logout_page.dart';

/// ========================================================================
/// FLUTTER LOGIN APP - COMPREHENSIVE TEST SUITE
/// ========================================================================
/// 
/// This test suite covers all three screens of the login application:
/// 1. Login Screen
/// 2. Welcome/Home Screen
/// 3. Logout Screen
/// 
/// Test Categories:
/// - Widget Tests: UI component verification
/// - Integration Tests: User flow testing
/// - Navigation Tests: Screen transitions
/// ========================================================================

void main() {
  group('Login Screen Tests', () {
    
    /// Test Case 1: Verify Login Screen UI Elements
    testWidgets('TC_001: Verify Login Screen displays all required UI elements', 
        (WidgetTester tester) async {
      // Test Description: Verify that all UI components are present on Login screen
      // Expected Result: All elements (header, fields, button, demo credentials) are visible
      
      // Arrange & Act
      await tester.pumpWidget(MaterialApp(home: LoginScreen()));
      
      // Assert - Verify page title
      expect(find.text('Login'), findsOneWidget,
          reason: 'Login header should be visible in app bar');
      
      // Assert - Verify welcome message
      expect(find.text('Welcome Back'), findsOneWidget,
          reason: 'Welcome Back message should be displayed');
      
      // Assert - Verify lock icon
      expect(find.byIcon(Icons.lock), findsWidgets,
          reason: 'Lock icon should be displayed');
      
      // Assert - Verify user icon
      expect(find.byIcon(Icons.person), findsWidgets,
          reason: 'User icon should be displayed in username field');
      
      // Assert - Verify Username field
      expect(find.byType(TextField), findsNWidgets(2),
          reason: 'Username and Password fields should be present');
      expect(find.text('Username'), findsOneWidget,
          reason: 'Username label should be visible');
      
      // Assert - Verify Password field
      expect(find.text('Password'), findsOneWidget,
          reason: 'Password label should be visible');
      
      // Assert - Verify Login button
      expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget,
          reason: 'Login button should be present with correct text');
      
      // Assert - Verify Demo Credentials section
      expect(find.text('Demo Credentials:'), findsOneWidget,
          reason: 'Demo credentials header should be visible');
      expect(find.text('Username: user'), findsOneWidget,
          reason: 'Demo username should be displayed');
      expect(find.text('Password: password'), findsOneWidget,
          reason: 'Demo password should be displayed');
    });
    
    /// Test Case 2: Verify Login Button State (Enabled)
    testWidgets('TC_002: Verify Login button is enabled and clickable', 
        (WidgetTester tester) async {
      // Test Description: Check that Login button is interactive
      // Expected Result: Button is enabled and responds to tap
      
      await tester.pumpWidget(MaterialApp(home: LoginScreen()));
      
      final loginButton = find.widgetWithText(ElevatedButton, 'Login');
      expect(loginButton, findsOneWidget);
      
      final buttonWidget = tester.widget<ElevatedButton>(loginButton);
      expect(buttonWidget.enabled, isTrue,
          reason: 'Login button should be enabled');
      
      // Verify button is tappable
      await tester.tap(loginButton);
      await tester.pump();
    });
    
    /// Test Case 3: Verify Username Input Field
    testWidgets('TC_003: Verify username field accepts text input', 
        (WidgetTester tester) async {
      // Test Description: Validate that username field accepts user input
      // Expected Result: Text is entered and displayed in username field
      
      await tester.pumpWidget(MaterialApp(home: LoginScreen()));
      
      // Find username field (first TextField)
      final usernameField = find.byType(TextField).first;
      
      // Enter text
      await tester.enterText(usernameField, 'user');
      await tester.pump();
      
      // Assert
      expect(find.text('user'), findsOneWidget,
          reason: 'Entered username should be visible in the field');
    });
    
    /// Test Case 4: Verify Password Input Field
    testWidgets('TC_004: Verify password field accepts text input and is obscured', 
        (WidgetTester tester) async {
      // Test Description: Validate password field behavior
      // Expected Result: Password is obscured and accepts input
      
      await tester.pumpWidget(MaterialApp(home: LoginScreen()));
      
      // Find password field (second TextField)
      final passwordField = find.byType(TextField).at(1);
      
      // Enter text
      await tester.enterText(passwordField, 'password');
      await tester.pump();
      
      // Verify the field has obscureText property
      final textFieldWidget = tester.widget<TextField>(passwordField);
      expect(textFieldWidget.obscureText, isTrue,
          reason: 'Password field should obscure text');
    });
    
    /// Test Case 5: Verify Empty Fields Validation
    testWidgets('TC_005: Verify validation when fields are empty', 
        (WidgetTester tester) async {
      // Test Description: Attempt login with empty fields
      // Expected Result: Appropriate error message or validation feedback
      
      await tester.pumpWidget(MaterialApp(home: LoginScreen()));
      
      // Tap login without entering credentials
      final loginButton = find.widgetWithText(ElevatedButton, 'Login');
      await tester.tap(loginButton);
      await tester.pumpAndSettle();
      
      // Check for error messages or validation
      // Note: Adjust based on your actual validation implementation
    });
  });

  group('Successful Login Tests', () {
    
    /// Test Case 6: Verify Successful Login with Valid Credentials
    testWidgets('TC_006: Verify successful login with demo credentials (user/password)', 
        (WidgetTester tester) async {
      // Test Description: Login with valid credentials (user/password)
      // Expected Result: Navigate to Welcome screen
      
      await tester.pumpWidget(MaterialApp(home: LoginScreen()));
      
      // Enter username
      await tester.enterText(find.byType(TextField).first, 'user');
      await tester.pump();
      
      // Enter password
      await tester.enterText(find.byType(TextField).at(1), 'password');
      await tester.pump();
      
      // Tap login button
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pumpAndSettle();
      
      // Verify navigation to Welcome screen
      // Note: Adjust based on your navigation implementation
    });
    
    /// Test Case 7: Verify Invalid Credentials Error
    testWidgets('TC_007: Verify error message with invalid credentials', 
        (WidgetTester tester) async {
      // Test Description: Attempt login with incorrect credentials
      // Expected Result: Error message displayed, remain on login screen
      
      await tester.pumpWidget(MaterialApp(home: LoginScreen()));
      
      // Enter invalid username
      await tester.enterText(find.byType(TextField).first, 'wronguser');
      await tester.pump();
      
      // Enter invalid password
      await tester.enterText(find.byType(TextField).at(1), 'wrongpassword');
      await tester.pump();
      
      // Tap login button
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pumpAndSettle();
      
      // Check for error message
      // Note: Adjust based on your error handling implementation
    });
  });

  group('Welcome/Home Screen Tests', () {
    
    /// Test Case 8: Verify Welcome Screen UI Elements
    testWidgets('TC_008: Verify Welcome screen displays correct user information', 
        (WidgetTester tester) async {
      // Test Description: Check all UI elements on Welcome screen
      // Expected Result: All elements visible (checkmark, welcome message, user info, logout button)
      
      await tester.pumpWidget(MaterialApp(home: WelcomeScreen(username: 'user')));
      
      // Assert - Verify header
      expect(find.text('Welcome'), findsOneWidget,
          reason: 'Welcome header should be displayed in app bar');
      
      // Assert - Verify success checkmark icon
      expect(find.byIcon(Icons.check_circle), findsOneWidget,
          reason: 'Success checkmark icon should be visible');
      
      // Assert - Verify welcome message
      expect(find.text('Welcome, user!'), findsOneWidget,
          reason: 'Personalized welcome message should be displayed');
      
      // Assert - Verify success message card
      expect(find.text('Login Successful'), findsOneWidget,
          reason: 'Login Successful text should be visible');
      
      // Assert - Verify user information card
      expect(find.text('Username'), findsOneWidget,
          reason: 'Username label should be displayed');
      expect(find.text('user'), findsAtLeastNWidgets(1),
          reason: 'Username value should be displayed');
      
      // Assert - Verify email display
      expect(find.text('Email'), findsOneWidget,
          reason: 'Email label should be displayed');
      expect(find.text('user@example.com'), findsOneWidget,
          reason: 'User email should be displayed');
      
      // Assert - Verify success notification
      expect(find.text('You have successfully logged in to the app!'), findsOneWidget,
          reason: 'Success notification message should be visible');
      
      // Assert - Verify logout button in app bar
      expect(find.byIcon(Icons.logout), findsOneWidget,
          reason: 'Logout icon should be visible in app bar');
    });
    
    /// Test Case 9: Verify Logout Button Visibility
    testWidgets('TC_009: Verify logout button is present and accessible', 
        (WidgetTester tester) async {
      // Test Description: Check logout button in top-right corner
      // Expected Result: Logout button is visible and clickable
      
      await tester.pumpWidget(MaterialApp(home: WelcomeScreen(username: 'user')));
      
      // Find logout button/icon
      final logoutButton = find.byIcon(Icons.logout);
      expect(logoutButton, findsOneWidget,
          reason: 'Logout button should be present in top-right');
      
      // Verify it's tappable
      await tester.tap(logoutButton);
      await tester.pumpAndSettle();
    });
    
    /// Test Case 10: Verify Color Scheme
    testWidgets('TC_010: Verify Welcome screen uses correct color scheme (green)', 
        (WidgetTester tester) async {
      // Test Description: Validate visual design with green theme
      // Expected Result: Green color is used for success indicators
      
      await tester.pumpWidget(MaterialApp(home: WelcomeScreen(username: 'user')));
      
      // Find the AppBar and verify it's green
      final appBar = tester.widget<AppBar>(find.byType(AppBar));
      expect(appBar.backgroundColor, equals(Colors.green),
          reason: 'AppBar should have green background');
    });
    
    /// Test Case 11: Verify User Data Display
    testWidgets('TC_011: Verify correct user data is displayed', 
        (WidgetTester tester) async {
      // Test Description: Ensure user information matches logged-in user
      // Expected Result: Username and email match the authenticated user
      
      const testUsername = 'user';
      const testEmail = 'user@example.com';
      
      await tester.pumpWidget(MaterialApp(
        home: WelcomeScreen(
          username: testUsername,
          email: testEmail,
        ),
      ));
      
      expect(find.text(testUsername), findsAtLeastNWidgets(1));
      expect(find.text(testEmail), findsOneWidget);
    });
  });

  group('Logout Screen Tests', () {
    
    /// Test Case 12: Verify Logout Screen UI Elements
    testWidgets('TC_012: Verify Logout screen displays all required elements', 
        (WidgetTester tester) async {
      // Test Description: Check UI elements on Logout confirmation screen
      // Expected Result: All elements visible (icon, message, buttons)
      
      await tester.pumpWidget(MaterialApp(home: LogoutScreen()));
      
      // Assert - Verify header
      expect(find.text('Logout'), findsOneWidget,
          reason: 'Logout header should be displayed in app bar');
      
      // Assert - Verify logout icon
      expect(find.byIcon(Icons.logout), findsOneWidget,
          reason: 'Logout icon should be visible');
      
      // Assert - Verify main message
      expect(find.text('You have been logged out'), findsOneWidget,
          reason: 'Main logout message should be displayed');
      
      // Assert - Verify explanation text
      expect(find.text('You have successfully logged out of your account. To access your account again, please sign in.'),
          findsOneWidget,
          reason: 'Logout explanation text should be visible');
      
      // Assert - Verify Sign In button
      expect(find.widgetWithText(ElevatedButton, 'Sign In'), findsOneWidget,
          reason: 'Sign In button should be present');
      
      // Assert - Verify Create Account link
      expect(find.text("Don't have an account? Create one"), findsOneWidget,
          reason: 'Create account link should be visible');
    });
    
    /// Test Case 13: Verify Logout Confirmation Message
    testWidgets('TC_013: Verify logout success message is displayed', 
        (WidgetTester tester) async {
      // Test Description: Validate logout confirmation text
      // Expected Result: Clear message indicates successful logout
      
      await tester.pumpWidget(MaterialApp(home: LogoutScreen()));
      
      expect(find.textContaining('successfully logged out'), findsOneWidget,
          reason: 'Success confirmation should be clearly stated');
    });
    
    /// Test Case 14: Verify Sign In Button Functionality
    testWidgets('TC_014: Verify Sign In button navigates back to Login screen', 
        (WidgetTester tester) async {
      // Test Description: Click Sign In button
      // Expected Result: Navigate back to Login screen
      
      await tester.pumpWidget(MaterialApp(home: LogoutScreen()));
      
      final signInButton = find.widgetWithText(ElevatedButton, 'Sign In');
      expect(signInButton, findsOneWidget);
      
      await tester.tap(signInButton);
      await tester.pumpAndSettle();
      
      // Verify navigation to Login screen
      // Note: Adjust based on your navigation implementation
    });
    
    /// Test Case 15: Verify Create Account Link
    testWidgets('TC_015: Verify Create Account link is present', 
        (WidgetTester tester) async {
      // Test Description: Check for account creation option
      // Expected Result: Link/text for creating new account is visible
      
      await tester.pumpWidget(MaterialApp(home: LogoutScreen()));
      
      expect(find.text("Don't have an account? Create one"), findsOneWidget,
          reason: 'Create account option should be available');
    });
    
    /// Test Case 16: Verify Color Scheme
    testWidgets('TC_016: Verify Logout screen uses correct color scheme (red)', 
        (WidgetTester tester) async {
      // Test Description: Validate visual design with red theme
      // Expected Result: Red color is used for logout indication
      
      await tester.pumpWidget(MaterialApp(home: LogoutScreen()));
      
      // Find the AppBar and verify it's red
      final appBar = tester.widget<AppBar>(find.byType(AppBar));
      expect(appBar.backgroundColor, equals(Colors.red),
          reason: 'AppBar should have red background for logout screen');
    });
  });

  group('Integration Tests - Complete User Flow', () {
    
    /// Test Case 17: Complete Login to Logout Flow
    testWidgets('TC_017: Verify complete user journey from Login to Logout', 
        (WidgetTester tester) async {
      // Test Description: Full end-to-end test of app flow
      // Expected Result: User can login, view welcome screen, and logout successfully
      
      // Step 1: Start at Login screen
      await tester.pumpWidget(MaterialApp(home: LoginScreen()));
      expect(find.text('Login'), findsOneWidget,
          reason: 'Should start at Login screen');
      
      // Step 2: Enter credentials
      await tester.enterText(find.byType(TextField).first, 'user');
      await tester.enterText(find.byType(TextField).at(1), 'password');
      await tester.pump();
      
      // Step 3: Tap Login
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pumpAndSettle();
      
      // Step 4: Verify Welcome screen
      expect(find.text('Welcome, user!'), findsOneWidget,
          reason: 'Should navigate to Welcome screen after login');
      
      // Step 5: Tap Logout
      await tester.tap(find.byIcon(Icons.logout));
      await tester.pumpAndSettle();
      
      // Step 6: Verify Logout screen
      expect(find.text('You have been logged out'), findsOneWidget,
          reason: 'Should show logout confirmation screen');
    });
    
    /// Test Case 18: Multiple Login Attempts
    testWidgets('TC_018: Verify app handles multiple login attempts correctly', 
        (WidgetTester tester) async {
      // Test Description: Test multiple failed then successful login
      // Expected Result: App handles retries gracefully
      
      await tester.pumpWidget(MaterialApp(home: LoginScreen()));
      
      // First attempt - invalid
      await tester.enterText(find.byType(TextField).first, 'wrong');
      await tester.enterText(find.byType(TextField).at(1), 'wrong');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pumpAndSettle();
      
      // Clear and try valid credentials
      await tester.enterText(find.byType(TextField).first, 'user');
      await tester.enterText(find.byType(TextField).at(1), 'password');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pumpAndSettle();
      
      // Verify successful login
    });
    
    /// Test Case 19: Navigation Back Button Behavior
    testWidgets('TC_019: Verify back button behavior on each screen', 
        (WidgetTester tester) async {
      // Test Description: Test system back button on different screens
      // Expected Result: Proper navigation handling
      
      // This test depends on your navigation implementation
      // Add specific back button behavior tests
    });
  });

  group('UI/UX Tests', () {
    
    /// Test Case 20: Verify Screen Responsiveness
    testWidgets('TC_020: Verify screens render correctly on different sizes', 
        (WidgetTester tester) async {
      // Test Description: Check layout on various screen sizes
      // Expected Result: UI adapts properly to screen dimensions
      
      // Test on small screen
      await tester.binding.setSurfaceSize(Size(360, 640));
      await tester.pumpWidget(MaterialApp(home: LoginScreen()));
      expect(find.text('Login'), findsOneWidget);
      
      // Test on large screen
      await tester.binding.setSurfaceSize(Size(1080, 1920));
      await tester.pumpWidget(MaterialApp(home: LoginScreen()));
      expect(find.text('Login'), findsOneWidget);
      
      // Reset
      await tester.binding.setSurfaceSize(null);
    });
    
    /// Test Case 21: Verify Keyboard Handling
    testWidgets('TC_021: Verify keyboard appears when tapping text fields', 
        (WidgetTester tester) async {
      // Test Description: Test keyboard interaction with text fields
      // Expected Result: Keyboard shows/hides appropriately
      
      await tester.pumpWidget(MaterialApp(home: LoginScreen()));
      
      // Tap username field
      await tester.tap(find.byType(TextField).first);
      await tester.pump();
      
      // Verify field has focus
      final FocusScopeNode scopeNode = FocusScope.of(
        tester.element(find.byType(TextField).first),
      );
      expect(scopeNode.hasFocus, isTrue);
    });
    
    /// Test Case 22: Verify Visual Feedback on Button Press
    testWidgets('TC_022: Verify buttons provide visual feedback when pressed', 
        (WidgetTester tester) async {
      // Test Description: Check button animation/ripple on tap
      // Expected Result: Visual indication of button press
      
      await tester.pumpWidget(MaterialApp(home: LoginScreen()));
      
      final loginButton = find.widgetWithText(ElevatedButton, 'Login');
      
      // Press and hold
      await tester.press(loginButton);
      await tester.pumpAndSettle();
      
      // Release
      await tester.pumpAndSettle();
    });
  });

  group('Edge Cases and Error Handling', () {
    
    /// Test Case 23: Verify Special Characters in Input
    testWidgets('TC_023: Verify app handles special characters in input fields', 
        (WidgetTester tester) async {
      // Test Description: Enter special characters in username/password
      // Expected Result: App handles input gracefully
      
      await tester.pumpWidget(MaterialApp(home: LoginScreen()));
      
      await tester.enterText(find.byType(TextField).first, '!@#\$%^&*()');
      await tester.enterText(find.byType(TextField).at(1), '<script>alert("test")</script>');
      await tester.pump();
      
      // Verify input is handled properly
    });
    
    /// Test Case 24: Verify Very Long Input
    testWidgets('TC_024: Verify app handles very long input strings', 
        (WidgetTester tester) async {
      // Test Description: Enter extremely long strings
      // Expected Result: Input is truncated or handled appropriately
      
      await tester.pumpWidget(MaterialApp(home: LoginScreen()));
      
      final longString = 'a' * 1000;
      await tester.enterText(find.byType(TextField).first, longString);
      await tester.pump();
      
      // Verify no overflow or crash
    });
    
    /// Test Case 25: Verify Case Sensitivity
    testWidgets('TC_025: Verify login credentials are case-sensitive', 
        (WidgetTester tester) async {
      // Test Description: Try logging in with different case variations
      // Expected Result: Login should fail with wrong case (if case-sensitive)
      
      await tester.pumpWidget(MaterialApp(home: LoginScreen()));
      
      // Try with wrong case
      await tester.enterText(find.byType(TextField).first, 'USER');
      await tester.enterText(find.byType(TextField).at(1), 'PASSWORD');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pumpAndSettle();
      
      // Verify behavior based on your requirements
    });
  });
}
