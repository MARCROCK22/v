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
	f := kind[[]int, string]
	g := kind[string, []int]
	h := kind[[]int, []f64]
	println(f())
	println(g())
	println(h())
}
