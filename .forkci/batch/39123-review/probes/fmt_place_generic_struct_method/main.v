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

struct Box[T] {
	v T
}

fn (b Box[T]) run() string {
	f := one[[]T]
	g := one[map[string]T]
	return '${f()} ${g()}'
}

fn main() {
	b := Box[string]{'s'}
	println(b.run())
	c := Box[[]int]{[1]}
	println(c.run())
}
