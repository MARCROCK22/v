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
	f := one[map[[2]int]string]
	g := two[map[[2]int]string, int]
	h := two[bool, map[[2]int]string]
	a := f()
	b := one[map[[2]int]string]()
	println(a == b)
	println(g() == two[map[[2]int]string, int]())
	println(h() == two[bool, map[[2]int]string]())
}
