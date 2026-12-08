// Cross-file gd test: put cursor on `User` or `formatUser` in test.ts and hit <leader>gd

export interface User {
	name: string
	age: number
}

export function formatUser(user: User): string {
	return `${user.name} (${user.age})`
}
