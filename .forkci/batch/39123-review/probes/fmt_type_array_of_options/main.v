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

fn main() {
	f := one[[]?int]
	g := two[[]?int, int]
	h := two[bool, []?int]
	a := f()
	b := one[[]?int]()
	println(a == b)
	println(g() == two[[]?int, int]())
	println(h() == two[bool, []?int]())
}
