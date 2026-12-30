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

struct Row {}

fn Row.kind[A]() string {
	return A.name
}

fn main() {
	f := Row.kind[[]int]
	println(f())
}
