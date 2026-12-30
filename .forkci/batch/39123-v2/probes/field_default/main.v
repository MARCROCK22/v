fn kind[A, B]() string {
	return '${A.name} ${B.name}'
}

fn one[A]() string {
	return A.name
}

fn call(f fn () string) string {
	return f()
}

struct Keep {
	f fn () string = one[[]bool]
}

fn main() {
	println(Keep{}.f())
}
