import mid

struct Box[T] {
	k int = 9
	a T
}

fn (b Box[T]) get() T {
	return b.a
}

fn f() string {
	return Box[int]{ a: 4 }.get().str()
}

fn main() {
	println(f())
	m := mid.text()
	if m is string {
		println(m)
	}
}
