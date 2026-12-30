fn kind[A, B]() string {
	return '${A.name} ${B.name}'
}

fn one[A]() string {
	return A.name
}

fn call(f fn () string) string {
	return f()
}

fn run[A](_ A) {
	f := one[[]A]
	println(f())
	g := kind[map[string]A, []int]
	println(g())
	println(call(one[[]A]))
}

fn main() {
	run(1.5)
	run('s')
}
