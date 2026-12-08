// FORMATTING:  save this file with :w — prettier_d will auto-reformat the messy code below
// ORG IMPORTS: press <leader>oi to remove unused imports

import { User, formatUser } from "./types";
import {
    ID,
    Role,
    Config,
    buildConfig,
    Logger,
    Notifier,
    EmailNotifier,
} from "./utils";

const unused = "eslint should flag this as unused"; // LINTING: <leader>d to see the diagnostic

// ─── 1. CROSS-FILE → INTERFACE ───────────────────────────────────────────────
// DEFINITION: put cursor on `User` and press <leader>gd — jumps to types.ts
// HOVER:      press K on `User` to see the interface definition inline
//             press K again to jump INTO the hover window (useful for copying)
// TYPE DEF:   press <leader>ft on `user` parameter to jump to the User type
// RENAME:     press <leader>rn on `greet` to rename it across all files
function greet(user: User): string {
    return `hello, ${formatUser(user)}`; // gd on `formatUser` → types.ts
}

// ─── 2. CROSS-FILE → FUNCTION / INTERFACE ────────────────────────────────────
// gd on `buildConfig` → jumps to utils.ts function definition
// gd on `Config` → jumps to utils.ts interface
const cfg: Config = buildConfig("admin", true);

// ─── 3. CROSS-FILE → TYPE ALIAS ──────────────────────────────────────────────
// gd on `Role` → jumps to the union type alias in utils.ts
// gd on `ID` → jumps to the `type ID = string` alias in utils.ts
const role: Role = "admin";
const userId: ID = "abc-123";

// ─── 4. CROSS-FILE → CLASS & METHOD ──────────────────────────────────────────
// gd on `Logger` → jumps to the class definition in utils.ts
// gd on `.log` → jumps to the method definition on the class
const logger = new Logger("app");
logger.log(greet({ name: "cam", age: 99 }));

// ─── 5. SAME-FILE DEFINITION ─────────────────────────────────────────────────
// gd on `double` at the call site → jumps to the function definition below
const result = double(21);

function double(n: number): number {
    return n * 2;
}

// ─── 6. OPEN DEFINITION IN SPLIT ─────────────────────────────────────────────
// <leader>gS on any symbol → opens the definition in a vertical split
// Try it on `formatUser` to view types.ts side-by-side with this file

// ─── 7. IMPLEMENTATIONS ──────────────────────────────────────────────────────
// <leader>fi works on interface members, NOT regular functions.
// Put cursor on `send` on the next line and press <leader>fi →
// fzf shows EmailNotifier and SlackNotifier as the two concrete implementations.
const notifier: Notifier = new EmailNotifier();
notifier.send("hello");

// ─── 8. SIGNATURE HELP ───────────────────────────────────────────────────────
// While your cursor is inside the argument list of a function call, press <C-k>
// to see the full parameter signature — useful when you forget argument order.
//
// Try it: put cursor inside the parens on the next line and press <C-k>
buildConfig("editor", false); // <C-k> inside here → shows (role: Role, debug?: boolean)

// ─── 9. INLAY HINTS ──────────────────────────────────────────────────────────
// Inlay hints are ON by default — they show inferred types and parameter names
// as virtual text inline in the buffer.
//
// <leader>th toggles them on/off for the current buffer.
//
// Examples of what hints look like (virtual text shown after :):
const items = ["one", "two", "three"]; // hints show: items: string[]
const doubled = items.map(double); // hints show param name: double(value: ...)

// ─── 10. CODE ACTIONS ────────────────────────────────────────────────────────
// <leader>ca opens a menu of available fixes and refactors at the cursor.
// Most useful when there's a diagnostic — put cursor on an error and press it.
//
// Common actions ts_ls offers:
//   • Add missing import
//   • Fix typo / spelling suggestion
//   • Extract to function / variable
//   • Convert to arrow function
//   • Infer type annotation
//
// VISUAL MODE: visually select a block, then press <leader>ca →
// ts_ls offers range-aware actions like "Extract to function" or "Extract to constant".
// Try selecting the two lines below in visual mode and pressing <leader>ca:
const base = 100;
const scaled = base * 2 + 50;
//
// ORGANIZE IMPORTS: <leader>oi removes unused imports and sorts the rest.
// Try adding a bogus import below, save, then press <leader>oi:
// import { something } from "./types";

// ─── OTHER KEYBINDS ──────────────────────────────────────────────────────────
// REFERENCES: <leader>fr on any symbol → all usages across the workspace
// SYMBOLS:    <leader>fs → all symbols in this file (searchable outline)
//             <leader>fw → symbols across all files the LSP knows about
// DIAGNOSTICS: <leader>d cursor diagnostic, <leader>D line diagnostic
// NEXT/PREV:   <leader>nd / <leader>pd to jump between diagnostics
console.log(cfg, role, userId, result);
