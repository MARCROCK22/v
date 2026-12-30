import maker

struct Box[T] {
	k int = 9
	a T
}

fn f() string {
	return Box[int]{}.k.str()
}

fn main() {
	println(f())
	println(maker.get().v)
}
