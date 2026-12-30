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
	f := one[[]chan int]
	g := two[[]chan int, int]
	h := two[bool, []chan int]
	a := f()
	b := one[[]chan int]()
	println(a == b)
	println(g() == two[[]chan int, int]())
	println(h() == two[bool, []chan int]())
}
