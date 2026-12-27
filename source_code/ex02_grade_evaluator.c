/* Exercise 2: Score Range Validator & Grade Classifier (Multi-Branch Conditionals).
 * Usage: ex02_grade_evaluator.exe <score>
 */

#include <stdio.h>
#include <stdlib.h>

const char* evaluate_grade(int score) {
    if (score >= 90) return "O (Outstanding) - PASS";
    if (score >= 80) return "A+ (Excellent) - PASS";
    if (score >= 70) return "A (Very Good) - PASS";
    if (score >= 60) return "B+ (Good) - PASS";
    if (score >= 50) return "B (Pass) - PASS";
    return "U (Needs Improvement) - FAIL";
}

int main(int argc, char *argv[]) {
    int score;
    if (argc >= 2) {
        score = atoi(argv[1]);
    } else {
        printf("Enter marks (0-100): ");
        if (scanf("%d", &score) != 1) return 1;
    }

    if (score < 0 || score > 100) {
        printf("Validation Error: Score must be between 0 and 100 (got %d).\n", score);
        return 1;
    }

    printf("Score %d -> %s\n", score, evaluate_grade(score));
    return 0;
}
