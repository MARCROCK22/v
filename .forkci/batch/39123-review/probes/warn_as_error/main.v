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

fn (r Row) kind[A]() string {
	return A.name
}

fn main() {
	f := one[[]int]
	g := two[map[string]int, [2]int]
	h := Row{}.kind[[][]int]
	println(f() + g() + h() + call(one[Box[[]int]]))
}

struct Box[T] {
	v T
}
