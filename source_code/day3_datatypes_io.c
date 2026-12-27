/* Day 3: C Data Types, sizeof() Memory Inspection, Division Rules, and I/O.
 * Domain 2 - Software Development & Cloud Technologies (Amazon HackOn)
 * Supports "--demo" flag for deterministic automated verification or interactive stdin.
 */

#include <stdio.h>
#include <string.h>

int main(int argc, char *argv[]) {
    char student_name[64];
    int solved_count;
    double hours_practiced;
    int is_git_ready;

    if (argc > 1 && strcmp(argv[1], "--demo") == 0) {
        strcpy(student_name, "SURENDHAR S");
        solved_count = 5;
        hours_practiced = 4.25;
        is_git_ready = 1;
    } else {
        printf("Enter student name: ");
        if (fgets(student_name, sizeof(student_name), stdin) == NULL) return 1;
        student_name[strcspn(student_name, "\r\n")] = '\0';
        printf("Enter exercises solved (0-5): ");
        if (scanf("%d", &solved_count) != 1) return 1;
        printf("Enter hours practiced: ");
        if (scanf("%lf", &hours_practiced) != 1) return 1;
        printf("Is Git ready (1=yes, 0=no): ");
        if (scanf("%d", &is_git_ready) != 1) return 1;
    }

    int integer_div = solved_count / 2;
    double float_div = (double)solved_count / 5.0 * 100.0;

    printf("=== DAY 3 (C11): DATA TYPES, SIZEOF & FORMATTED I/O ===\n");
    printf("Student Name        : %s\n", student_name);
    printf("Exercises Solved    : %d (sizeof int = %zu bytes)\n", solved_count, sizeof(int));
    printf("Hours Practiced     : %.2f (sizeof double = %zu bytes)\n", hours_practiced, sizeof(double));
    printf("Char/Long Sizes     : sizeof(char)=%zu, sizeof(long long)=%zu\n", sizeof(char), sizeof(long long));
    printf("Git Ready Flag      : %s\n", is_git_ready ? "true" : "false");
    printf("Integer Division 5/2: %d\n", integer_div);
    printf("Cast Float Pct      : %.2f%%\n", float_div);
    return 0;
}
