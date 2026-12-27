/**
 * Day 1: Domain 2 Baseline Assessment (Amazon HackOn)
 * Covers Programming Knowledge (6) & Logical/Algorithmic Reasoning (6).
 *
 * Modes:
 *   node amazon_baseline_assessment.js --validate-bank
 *   node amazon_baseline_assessment.js --show-questions
 *   node amazon_baseline_assessment.js   (interactive student attempt)
 */

const fs = require("fs");
const path = require("path");
const readline = require("readline");

const QUESTION_BANK = [
  {
    id: "AMZ-PR-01",
    category: "Programming Knowledge",
    prompt: "In C/Java, what is the value of `int x = 9 / 2;`?",
    options: ["4.5", "4", "5", "Compilation error"],
    answer: 1,
    explanation: "Dividing two integers performs integer division, truncating 4.5 to 4.",
  },
  {
    id: "AMZ-PR-02",
    category: "Programming Knowledge",
    prompt: "Which operator checks equality (not assignment) in C, C++, and Java?",
    options: ["=", "==", ":=", "->"],
    answer: 1,
    explanation: "`=` assigns a value, while `==` compares two primitive values for equality.",
  },
  {
    id: "AMZ-PR-03",
    category: "Programming Knowledge",
    prompt: "What is the time complexity of checking primality of n by testing divisors up to sqrt(n)?",
    options: ["O(1)", "O(log n)", "O(sqrt(n))", "O(n^2)"],
    answer: 2,
    explanation: "Looping while i * i <= n performs at most roughly sqrt(n) iterations.",
  },
  {
    id: "AMZ-PR-04",
    category: "Programming Knowledge",
    prompt: "In a `while` loop, what happens if the loop condition never becomes false and no `break` runs?",
    options: [
      "The compiler skips the loop",
      "An infinite loop occurs",
      "It runs exactly once",
      "Memory automatically doubles",
    ],
    answer: 1,
    explanation: "Without a reachable termination state, a loop executes indefinitely.",
  },
  {
    id: "AMZ-PR-05",
    category: "Programming Knowledge",
    prompt: "Why use `unsigned long long` instead of 32-bit `int` for computing 20! in C?",
    options: [
      "20! exceeds 2^31 - 1 and overflows signed 32-bit int",
      "`int` cannot multiply inside a `for` loop",
      "`unsigned long long` executes faster on GPUs",
      "`int` only stores negative numbers",
    ],
    answer: 0,
    explanation: "20! = 2,432,902,008,176,640,000, which fits in 64-bit unsigned long long but overflows 32-bit int.",
  },
  {
    id: "AMZ-PR-06",
    category: "Programming Knowledge",
    prompt: "Which Git command records staged changes permanently into the local commit history?",
    options: ["git status", "git init", "git commit -m \"msg\"", "git branch"],
    answer: 2,
    explanation: "`git commit` writes a new commit snapshot of the staged index.",
  },
  {
    id: "AMZ-LG-01",
    category: "Logical Reasoning",
    prompt: "According to Gregorian calendar rules, is the year 1900 a leap year?",
    options: [
      "Yes, because 1900 is divisible by 4",
      "No, because 1900 is divisible by 100 but not by 400",
      "Yes, because all century years are leap years",
      "No, because 1900 is odd",
    ],
    answer: 1,
    explanation: "Century years must be divisible by 400 to be leap years (2000 is; 1900 is not).",
  },
  {
    id: "AMZ-LG-02",
    category: "Logical Reasoning",
    prompt: "Trace: `int s = 0; for(int i = 1; i <= 4; i++) s += i * 2;` What is `s`?",
    options: ["10", "16", "20", "24"],
    answer: 2,
    explanation: "Sum = 2 + 4 + 6 + 8 = 20.",
  },
  {
    id: "AMZ-LG-03",
    category: "Logical Reasoning",
    prompt: "If Server A responds only when Auth=True AND Quota>0, when does it reject?",
    options: [
      "When Auth=True and Quota=5",
      "When Auth=True and Quota=0",
      "Only when both Auth=False and Quota=0",
      "Never",
    ],
    answer: 1,
    explanation: "With logical AND, either Auth=False or Quota<=0 evaluates the guard to false.",
  },
  {
    id: "AMZ-LG-04",
    category: "Logical Reasoning",
    prompt: "What are the first 6 Fibonacci numbers starting from 0, 1?",
    options: ["0, 1, 1, 2, 3, 5", "1, 2, 3, 5, 8, 13", "0, 1, 2, 3, 5, 8", "0, 1, 1, 3, 4, 7"],
    answer: 0,
    explanation: "Each term after 0 and 1 is the sum of the two preceding terms.",
  },
  {
    id: "AMZ-LG-05",
    category: "Logical Reasoning",
    prompt: "Which loop executes its body at least once even if the condition is initially false?",
    options: ["for loop", "while loop", "do-while loop", "recursive call"],
    answer: 2,
    explanation: "`do-while` checks the condition after executing the loop body.",
  },
  {
    id: "AMZ-LG-06",
    category: "Logical Reasoning",
    prompt: "Dry-run: `n = 29; sum = 0; while (n > 0) { sum += n % 10; n /= 10; }` Final `sum`?",
    options: ["2", "9", "11", "29"],
    answer: 2,
    explanation: "First iteration adds 9 (n=2); second adds 2 (n=0); sum = 11.",
  },
];

function validateBank() {
  const counts = {};
  const ids = new Set();
  for (const q of QUESTION_BANK) {
    if (ids.has(q.id)) throw new Error("Duplicate ID: " + q.id);
    ids.add(q.id);
    if (q.options.length !== 4 || q.answer < 0 || q.answer > 3) {
      throw new Error("Invalid schema on " + q.id);
    }
    counts[q.category] = (counts[q.category] || 0) + 1;
  }
  console.log("Bank validation PASSED:", QUESTION_BANK.length, "questions ->", JSON.stringify(counts));
}

function showQuestions() {
  QUESTION_BANK.forEach((q, idx) => {
    console.log(`\nQ${idx + 1}. [${q.category}] (${q.id}) ${q.prompt}`);
    q.options.forEach((opt, i) => console.log(`   ${String.fromCharCode(65 + i)}) ${opt}`));
  });
}

async function runInteractive() {
  const rl = readline.createInterface({ input: process.stdin, output: process.stdout });
  const ask = (txt) => new Promise((res) => rl.question(txt, res));
  console.log("=== AMAZON HACKON - DAY 1 BASELINE ASSESSMENT (12 QUESTIONS) ===");
  console.log("Student: SURENDHAR S | Register No: 7376251CS437");

  let score = 0;
  const catScores = {};
  const catTotals = {};
  const responses = [];

  for (let i = 0; i < QUESTION_BANK.length; i++) {
    const q = QUESTION_BANK[i];
    catTotals[q.category] = (catTotals[q.category] || 0) + 1;
    console.log(`\nQ${i + 1}/12 [${q.category}]: ${q.prompt}`);
    q.options.forEach((o, j) => console.log(`  ${j + 1}. ${o}`));
    let choice = -1;
    while (choice < 0 || choice > 3) {
      const ans = (await ask("Your choice (1-4): ")).trim();
      if (["1", "2", "3", "4"].includes(ans)) choice = Number(ans) - 1;
      else console.log("Enter 1, 2, 3, or 4.");
    }
    const ok = choice === q.answer;
    if (ok) {
      score++;
      catScores[q.category] = (catScores[q.category] || 0) + 1;
    } else {
      catScores[q.category] = catScores[q.category] || 0;
    }
    responses.push({ id: q.id, category: q.category, selected: choice, correct: q.answer, is_correct: ok });
  }
  rl.close();

  const payload = {
    student_name: "SURENDHAR S",
    register_number: "7376251CS437",
    challenge: "Amazon HackOn",
    domain: "Domain 2 - Software Development & Cloud Technologies",
    timestamp: new Date().toISOString(),
    score,
    total: QUESTION_BANK.length,
    percentage: Number(((score * 100) / QUESTION_BANK.length).toFixed(2)),
    responses,
  };
  const outPath = path.join(__dirname, "amazon_personal_attempt.json");
  fs.writeFileSync(outPath, JSON.stringify(payload, null, 2));
  console.log(`\nScore: ${score}/${QUESTION_BANK.length} (${payload.percentage}%)`);
  console.log("Saved attempt record to:", outPath);
}

if (process.argv.includes("--validate-bank")) {
  validateBank();
} else if (process.argv.includes("--show-questions")) {
  showQuestions();
} else {
  runInteractive();
}
