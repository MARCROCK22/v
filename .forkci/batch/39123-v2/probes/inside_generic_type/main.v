fn kind[A, B]() string {
	return '${A.name} ${B.name}'
}

fn one[A]() string {
	return A.name
}

fn call(f fn () string) string {
	return f()
}

struct Box[T] {
	value T
}

fn main() {
	f := one[Box[[]int]]
	g := kind[Box[map[string]int], []Box[int]]
	println(f())
	println(g())
	println(one[Box[[]int]]())
}
