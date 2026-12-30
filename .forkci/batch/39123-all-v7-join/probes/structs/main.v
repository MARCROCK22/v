fn kind[A, B]() string {
	return '${A.name} ${B.name}'
}

fn one[A]() string {
	return A.name
}

fn call(f fn () string) string {
	return f()
}

struct Point {
	n int
}

fn last[A](a A) A {
	return a
}

fn main() {
	f := one[[]Point]
	println(f())
	g := last[[]Point]
	println(g([Point{1}, Point{2}]).len)
	h := last[[]int]
	println(h([3, 4]))
}
