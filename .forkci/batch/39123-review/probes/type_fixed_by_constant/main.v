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

const size = 2

fn main() {
	f := one[[size]int]
	g := two[[size]int, int]
	h := two[bool, [size]int]
	a := f()
	b := one[[size]int]()
	println(a == b)
	println(g() == two[[size]int, int]())
	println(h() == two[bool, [size]int]())
}
