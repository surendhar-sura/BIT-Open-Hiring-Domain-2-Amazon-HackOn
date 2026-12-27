/* Exercise 5: Prime Checker & Digit Sum Analyzer (Nested/While Loops).
 * Usage: ex05_prime_and_digit_sum.exe <n>
 */

#include <stdio.h>
#include <stdlib.h>

int is_prime(int n) {
    if (n <= 1) return 0;
    if (n <= 3) return 1;
    if (n % 2 == 0 || n % 3 == 0) return 0;
    for (int i = 5; i * i <= n; i += 6) {
        if (n % i == 0 || n % (i + 2) == 0) return 0;
    }
    return 1;
}

int sum_digits(int n) {
    int temp = n < 0 ? -n : n;
    int total = 0;
    while (temp > 0) {
        total += temp % 10;
        temp /= 10;
    }
    return total;
}

int main(int argc, char *argv[]) {
    int n;
    if (argc >= 2) {
        n = atoi(argv[1]);
    } else {
        printf("Enter an integer: ");
        if (scanf("%d", &n) != 1) return 1;
    }

    printf("N=%d | Prime=%s | DigitSum=%d\n", n, is_prime(n) ? "YES" : "NO", sum_digits(n));
    return 0;
}
