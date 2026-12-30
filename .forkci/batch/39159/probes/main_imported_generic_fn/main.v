import maker

struct Box[T] {
	k int = 9
	a T
}

fn make[T](v T) Box[T] {
	return Box[T]{
		a: v
	}
}

fn f() string {
	return (make[int](5).a + make[int](5).k).str()
}

fn main() {
	println(f())
	println(maker.get().v)
}
