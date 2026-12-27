/* Exercise 4: Iterative Fibonacci Sequence Generator (Loop Control Flow).
 * Usage: ex04_fibonacci_series.exe <terms>  (valid range: 1..45)
 */

#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[]) {
    int terms;
    if (argc >= 2) {
        terms = atoi(argv[1]);
    } else {
        printf("Enter number of terms (1-45): ");
        if (scanf("%d", &terms) != 1) return 1;
    }

    if (terms < 1 || terms > 45) {
        printf("Validation Error: Terms must be between 1 and 45 (got %d).\n", terms);
        return 1;
    }

    unsigned long long a = 0, b = 1;
    printf("Fibonacci(%d):", terms);
    for (int i = 1; i <= terms; ++i) {
        printf(" %llu", a);
        unsigned long long next = a + b;
        a = b;
        b = next;
    }
    printf("\n");
    return 0;
}
