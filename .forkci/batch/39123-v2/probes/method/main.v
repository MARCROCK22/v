fn kind[A, B]() string {
	return '${A.name} ${B.name}'
}

fn one[A]() string {
	return A.name
}

fn call(f fn () string) string {
	return f()
}

struct Row {}

fn (r Row) kind[A]() string {
	return A.name
}

fn main() {
	r := Row{}
	f := r.kind[[]int]
	println(f())
	g := r.kind[map[string]int]
	println(g())
}
