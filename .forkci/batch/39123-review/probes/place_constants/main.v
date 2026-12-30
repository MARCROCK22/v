fn one[A]() string {
	return A.name
}

fn two[A, B]() string {
	return '${A.name} ${B.name}'
}

fn last[A](a A) A {
	return a
}

fn call(f fn () string) string {
	return f()
}

const saved = one[[]u8]
const table = [one[[]int], one[map[string]int]]
const named = {
	'a': one[[][]int]
}

fn main() {
	println(saved())
	println(table[1]())
	println(named['a']())
}
