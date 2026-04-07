// ==========================================
// Math Utilities (init.q)
// ==========================================


// Greatest Common Divisor (Euclidean algorithm)
gcd: {$[y=0; abs x; .z.s[y; x mod y]]};

// Least Common Multiple
lcm: {$[0=x*y; 0; abs[x*y] div gcd[x; y]]};

// Primality test
isPrime: {$[x<2; 0b; x=2; 1b; 0=x mod 2; 0b; 0<min x mod 2_til 1+ceiling sqrt x]};

// Factorial
fact: {prd 1+til x};

// Fibonacci sequence (generates the first x numbers)
fib: {$[x<1; `long$(); x=1; enlist 0; x=2; 0 1; {x,sum -2#x}/[x-2; 0 1]]};

export:([gcd; lcm; isPrime; fact; fib]);
