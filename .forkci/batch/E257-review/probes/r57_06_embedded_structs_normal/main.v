struct Base {
mut:
	n int
}

struct Holder[T] {
mut:
	held T
}

struct Box[T] {
	Base
	Holder[T]
mut:
	value T
}

fn f(value int) {
	mut b := Box[int]{}
	b.n = 2
	b.held = value
	b.Base.n++
	println(b.n)
	println(b.held)
	b.Base = Base{
		n: 5
	}
	println(b.n)
}

fn main() {
	f(1)
}
