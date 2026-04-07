src: use `cosalib

// Simple test runner
assert: {[msg; expr; expected]
    res: expr~expected;
    if[res; -1 "PASS: ", msg];
    if[not res; -1 "FAIL: ", msg, " (Expected: ", .Q.s1[expected], ", Got: ", .Q.s1[expr], ")"];
    res
 };

-1 "Running tests for src/init.q...\n";
results: ();

// Test gcd
results,: assert["gcd of 54 and 24 is 6"; src.gcd[54; 24]; 6];
results,: assert["gcd of 17 and 13 is 1"; src.gcd[17; 13]; 1];

// Test lcm
results,: assert["lcm of 4 and 6 is 12"; src.lcm[4; 6]; 12];
results,: assert["lcm of 21 and 6 is 42"; src.lcm[21; 6]; 42];

// Test isPrime
results,: assert["isPrime 2 is true"; src.isPrime[2]; 1b];
results,: assert["isPrime 17 is true"; src.isPrime[17]; 1b];
results,: assert["isPrime 15 is false"; src.isPrime[15]; 0b];
results,: assert["isPrime 1 is false"; src.isPrime[1]; 0b];

// Test fact
results,: assert["fact 5 is 120"; src.fact[5]; 120];
results,: assert["fact 0 is 1"; src.fact[0]; 1];

// Test fib
results,: assert["fib 5 is 0 1 1 2 3"; src.fib[5]; 0 1 1 2 3];
results,: assert["fib 1 is 0"; src.fib[1]; enlist 0];

// Final evaluation
-1 "";
if[all results;
    -1 "SUCCESS: All tests passed successfully!";
    exit 0;
 ];
if[not all results;
    -1 "ERROR: Some tests failed!";
    exit 1;
 ];
