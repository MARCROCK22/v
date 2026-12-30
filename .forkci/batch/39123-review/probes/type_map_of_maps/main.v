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
	f := one[map[string]map[int][]string]
	g := two[map[string]map[int][]string, int]
	h := two[bool, map[string]map[int][]string]
	a := f()
	b := one[map[string]map[int][]string]()
	println(a == b)
	println(g() == two[map[string]map[int][]string, int]())
	println(h() == two[bool, map[string]map[int][]string]())
}
