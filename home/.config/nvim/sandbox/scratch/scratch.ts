// TypeScript scratch file — mess around freely, LSP is active

function greet(name: string): string {
	return `hello, ${name}`
}

function add(a: number, b: number): number {
	return a + b
}

const items: string[] = ["one", "two", "three"]

items.forEach((item, i) => {
	console.log(i, item)
})

console.log(greet("world"))
console.log(add(1, 2))
