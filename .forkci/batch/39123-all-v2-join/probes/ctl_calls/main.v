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
	println(one[[]int]())
	println(kind[map[string]int, []string]())
	f := one[int]
	println(f())
}
