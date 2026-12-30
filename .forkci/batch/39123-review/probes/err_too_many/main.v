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

const numbers = [1, 2]

struct S {
	xs []int
}

fn plain() string {
	return 'p'
}

fn main() {
	f := one[[]int, string]
	println(f())
}
