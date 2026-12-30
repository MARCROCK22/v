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
	if true {
		one := [7, 8]
		println(one[0])
	}
	f := one[[]int]
	println(f())
	if true {
		two := {
			'k': 1
		}
		println(two['k'])
	}
	g := two[[]int, string]
	println(g())
}
