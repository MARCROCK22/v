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

fn main() {
	f := one[[]Box[[]int]]
	g := two[[]Box[[]int], int]
	h := two[bool, []Box[[]int]]
	a := f()
	b := one[[]Box[[]int]]()
	println(a == b)
	println(g() == two[[]Box[[]int], int]())
	println(h() == two[bool, []Box[[]int]]())
}
