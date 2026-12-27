/* Exercise 3: Iterative Factorial Calculator (For Loop + Overflow Guard).
 * Usage: ex03_factorial_calculator.exe <n>  (valid range: 0..20)
 */

#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[]) {
    int n;
    if (argc >= 2) {
        n = atoi(argv[1]);
    } else {
        printf("Enter integer N (0-20): ");
        if (scanf("%d", &n) != 1) return 1;
    }

    if (n < 0 || n > 20) {
        printf("Validation Error: N must be in range 0..20 for 64-bit unsigned int (got %d).\n", n);
        return 1;
    }

    unsigned long long fact = 1ULL;
    for (int i = 2; i <= n; ++i) {
        fact *= (unsigned long long)i;
    }
    printf("%d! = %llu\n", n, fact);
    return 0;
}
