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

enum Color {
	red
}

fn main() {
	f := one[map[Color][]Color]
	g := two[map[Color][]Color, int]
	h := two[bool, map[Color][]Color]
	a := f()
	b := one[map[Color][]Color]()
	println(a == b)
	println(g() == two[map[Color][]Color, int]())
	println(h() == two[bool, map[Color][]Color]())
}
