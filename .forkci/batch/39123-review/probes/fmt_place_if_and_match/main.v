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
	n := 2
	f := if n > 1 { one[[]int] } else { one[[]string] }
	println(f())
	g := match n {
		1 { one[[]u8] }
		else { one[map[string]u8] }
	}
	println(g())
}
