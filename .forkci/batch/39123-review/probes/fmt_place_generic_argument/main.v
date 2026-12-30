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

fn apply[X](f fn (X) X, x X) X {
	return f(x)
}

fn main() {
	println(apply(last[[]int], [1, 2]))
	println(apply(last[map[string]int], {
		'a': 1
	}))
}
