// Extra definitions for <leader>gd practice

export type ID = string; // type alias — gd jumps here from test.ts

export type Role = "admin" | "viewer" | "editor"; // union type alias

export interface Config {
    debug: boolean;
    maxRetries: number;
    role: Role; // gd on `Role` jumps to the union above
}

export function buildConfig(role: Role, debug = false): Config {
    return { debug, maxRetries: 3, role };
}

export class Logger {
    private prefix: string;

    constructor(prefix: string) {
        this.prefix = prefix;
    }

    log(msg: string): void {
        console.log(`[${this.prefix}] ${msg}`);
    }
}

// ─── IMPLEMENTATIONS (<leader>fi) ────────────────────────────────────────────
// <leader>fi finds concrete implementations of an interface method.
// It only works on interface members — not on regular functions.
//
// Put cursor on `send` in the Notifier interface and press <leader>fi →
// fzf shows both EmailNotifier and SlackNotifier as implementations.

export interface Notifier {
    send(msg: string): void; // <leader>fi here → lists all classes that implement this
}

export class EmailNotifier implements Notifier {
    send(msg: string): void { // <leader>fi here → same result
        console.log(`email: ${msg}`);
    }
}

export class SlackNotifier implements Notifier {
    send(msg: string): void {
        console.log(`slack: ${msg}`);
    }
}
