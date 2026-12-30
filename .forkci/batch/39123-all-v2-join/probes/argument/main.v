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
	println(call(one[[]int]))
	println(call(kind[map[string]int, []bool]))
}
