struct Box[T] {
	fixed T
mut:
	value T
	size  int
}

fn (shared b Box[int]) set(value int) {
	lock b {
		b.fixed = value
		b.value = value
	}
}

fn f(value int) {
	shared b := Box[int]{}
	b.set(value)
	rlock b {
		println(b.fixed)
	}
}

fn main() {
	f(1)
}
