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

fn main() {
	mut f := one[int]
	println(f())
	f = one[[]int]
	println(f())
	f = one[map[string]int]
	println(f())
}
