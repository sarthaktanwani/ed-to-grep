#!/bin/bash
EXE=grep

# cleanup before starting
rm -f f1.txt f2.txt out

echo "Running simple tests..."

# Test 1: Match in single file
echo -e "apple\nbanana\ncherry" > f1.txt
$EXE apple f1.txt > out
if grep -q "apple" out && [ $? -eq 0 ]; then
    echo "Test 1 PASSED"
else
    echo "Test 1 FAILED"
fi

# Test 2: No match in single file
$EXE grape f1.txt > out
if [ ! -s out ] && [ $? -eq 1 ]; then
    echo "Test 2 PASSED"
else
    echo "Test 2 FAILED"
fi

# Test 3: Multiple files, expect filename prefixes
echo "apple" > f1.txt
echo "banana" > f2.txt
$EXE a f1.txt f2.txt > out
if grep -q "f1.txt:apple" out && grep -q "f2.txt:banana" out; then
    echo "Test 3 PASSED"
else
    echo "Test 3 FAILED"
fi

# Test 4: Stdin input match
echo -e "dog\nelephant" | $EXE ele > out
if grep -q "elephant" out; then
    echo "Test 4 PASSED"
else
    echo "Test 4 FAILED"
fi

# Test 5: Empty input from stdin
echo -n "" | $EXE anything > out
code=$?
if [ ! -s out ] && [ $code -eq 1 ]; then
    echo "Test 5 PASSED"
else
    echo "Test 5 FAILED"
fi

echo "All simple tests done."