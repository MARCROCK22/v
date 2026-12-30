struct State {
mut:
	n int
}

struct Box[T] {
	state shared State
mut:
	value T
}

fn f[T](value T) {
	mut b := Box[T]{}
	b.value = value
	lock b.state {
		b.state.n = 3
	}
	rlock b.state {
		println(b.state.n)
	}
	println(b.value)
}

fn main() {
	f(1)
}
