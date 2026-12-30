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
	f := one[[]Color]
	g := two[[]Color, int]
	h := two[bool, []Color]
	a := f()
	b := one[[]Color]()
	println(a == b)
	println(g() == two[[]Color, int]())
	println(h() == two[bool, []Color]())
}
