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
	f := one[map[string]fn () int]
	g := two[map[string]fn () int, int]
	h := two[bool, map[string]fn () int]
	a := f()
	b := one[map[string]fn () int]()
	println(a == b)
	println(g() == two[map[string]fn () int, int]())
	println(h() == two[bool, map[string]fn () int]())
}
