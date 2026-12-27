/* Exercise 1: Gregorian Leap Year Validator (Compound Conditionals).
 * Usage: ex01_leap_year_validator.exe <year>
 */

#include <stdio.h>
#include <stdlib.h>

int is_leap_year(int year) {
    return (year % 400 == 0) || (year % 4 == 0 && year % 100 != 0);
}

int main(int argc, char *argv[]) {
    int year;
    if (argc >= 2) {
        year = atoi(argv[1]);
    } else {
        printf("Enter year (> 0): ");
        if (scanf("%d", &year) != 1) return 1;
    }

    if (year <= 0) {
        printf("Validation Error: Year must be positive (got %d).\n", year);
        return 1;
    }

    printf("%d is %s\n", year, is_leap_year(year) ? "Leap Year" : "Not a Leap Year");
    return 0;
}
