#!/bin/bash

echo "🔍 Checking integration_test.dart configuration..."
echo ""

# Check if file exists
if [ ! -f "test/integration_test.dart" ]; then
    echo "❌ test/integration_test.dart not found!"
    exit 1
fi

echo "✅ File exists"
echo ""

# Check imports
echo "📦 Checking imports (first 10 lines):"
echo "-----------------------------------"
head -10 test/integration_test.dart
echo ""

# Check for commented import
if grep -q "^// import.*main.dart" test/integration_test.dart; then
    echo "⚠️  WARNING: main.dart import is COMMENTED OUT!"
    echo "   Found: $(grep "^// import.*main.dart" test/integration_test.dart)"
    echo ""
    echo "   FIX: Open test/integration_test.dart and remove the '//' from line 6"
    echo "   Change: // import 'package:my_login_app/main.dart';"
    echo "   To:     import 'package:my_login_app/main.dart';"
    echo ""
else
    echo "✅ Import is uncommented"
    echo ""
fi

# Check for mock classes
echo "🎭 Checking for mock classes at bottom:"
echo "----------------------------------------"
if grep -q "^class MyApp extends StatelessWidget" test/integration_test.dart; then
    echo "⚠️  WARNING: Mock MyApp class FOUND!"
    echo "   This conflicts with the real MyApp from main.dart"
    echo ""
    echo "   FIX: Delete everything from line ~300 to end of file"
    echo "   Search for 'MOCK APP FOR TESTING' and delete from there"
    echo ""
    
    # Show where mock starts
    LINE_NUM=$(grep -n "^class MyApp extends StatelessWidget" test/integration_test.dart | cut -d: -f1)
    echo "   Mock MyApp starts at line: $LINE_NUM"
    echo ""
else
    echo "✅ No mock MyApp found (good!)"
    echo ""
fi

# Check package name
echo "📦 Checking package name:"
echo "-------------------------"
PACKAGE_NAME=$(grep "^name:" pubspec.yaml | awk '{print $2}')
echo "Your package name: $PACKAGE_NAME"
echo ""

# Check if main.dart exists
echo "📄 Checking main.dart:"
echo "---------------------"
if [ -f "lib/main.dart" ]; then
    echo "✅ lib/main.dart exists"
    echo ""
    echo "Classes in main.dart:"
    grep "^class.*App" lib/main.dart || echo "   (No App class found)"
    echo ""
else
    echo "❌ lib/main.dart NOT FOUND!"
    echo "   You need to create this file or adjust the import path"
    echo ""
fi

# Summary
echo "📊 SUMMARY & FIXES:"
echo "==================="
echo ""

ISSUES=0

if grep -q "^// import.*main.dart" test/integration_test.dart; then
    echo "❌ ISSUE 1: Uncomment the main.dart import"
    ISSUES=$((ISSUES+1))
fi

if grep -q "^class MyApp extends StatelessWidget" test/integration_test.dart; then
    echo "❌ ISSUE 2: Delete mock classes at bottom of file"
    ISSUES=$((ISSUES+1))
fi

if [ ! -f "lib/main.dart" ]; then
    echo "❌ ISSUE 3: lib/main.dart doesn't exist"
    ISSUES=$((ISSUES+1))
fi

if [ $ISSUES -eq 0 ]; then
    echo "✅ No obvious issues found!"
    echo ""
    echo "Your import should look like:"
    echo "   import 'package:$PACKAGE_NAME/main.dart';"
    echo ""
    echo "If tests still fail, share your lib/main.dart file"
else
    echo ""
    echo "Fix the $ISSUES issue(s) above and try again"
fi

echo ""
echo "==================="
