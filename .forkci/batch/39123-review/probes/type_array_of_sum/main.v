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

type Sum = int | string

fn main() {
	f := one[[]Sum]
	g := two[[]Sum, int]
	h := two[bool, []Sum]
	a := f()
	b := one[[]Sum]()
	println(a == b)
	println(g() == two[[]Sum, int]())
	println(h() == two[bool, []Sum]())
}
