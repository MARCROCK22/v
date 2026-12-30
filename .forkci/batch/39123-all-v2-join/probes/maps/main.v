fn kind[A, B]() string {
	return '${A.name} ${B.name}'
}

fn one[A]() string {
	return A.name
}

fn call(f fn () string) string {
	return f()
}

fn main() {
	f := one[map[string]int]
	g := kind[map[int][]string, string]
	println(f())
	println(g())
}
