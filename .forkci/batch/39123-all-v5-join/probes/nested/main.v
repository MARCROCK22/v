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
	f := one[[][]int]
	g := one[[]map[string][]int]
	h := one[[2][]int]
	k := one[[][2]int]
	println(f())
	println(g())
	println(h())
	println(k())
}
