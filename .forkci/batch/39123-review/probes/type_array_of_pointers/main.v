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

struct Point {
	n int
}

fn main() {
	f := one[[]&Point]
	g := two[[]&Point, int]
	h := two[bool, []&Point]
	a := f()
	b := one[[]&Point]()
	println(a == b)
	println(g() == two[[]&Point, int]())
	println(h() == two[bool, []&Point]())
}
