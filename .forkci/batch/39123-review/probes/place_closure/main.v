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
	f := one[[]int]
	g := fn [f] () string {
		h := one[[]f64]
		return f() + h()
	}
	println(g())
}
