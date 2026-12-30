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

type Id = int

fn main() {
	f := one[[]Id]
	g := two[[]Id, int]
	h := two[bool, []Id]
	a := f()
	b := one[[]Id]()
	println(a == b)
	println(g() == two[[]Id, int]())
	println(h() == two[bool, []Id]())
}
