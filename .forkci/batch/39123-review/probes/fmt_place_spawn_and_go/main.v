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
	t := spawn call(one[[]int])
	println(t.wait())
	u := go call(one[map[string]int])
	println(u.wait())
}
