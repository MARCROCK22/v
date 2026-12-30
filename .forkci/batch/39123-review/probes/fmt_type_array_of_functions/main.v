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
	f := one[[]fn (int) string]
	g := two[[]fn (int) string, int]
	h := two[bool, []fn (int) string]
	a := f()
	b := one[[]fn (int) string]()
	println(a == b)
	println(g() == two[[]fn (int) string, int]())
	println(h() == two[bool, []fn (int) string]())
}
