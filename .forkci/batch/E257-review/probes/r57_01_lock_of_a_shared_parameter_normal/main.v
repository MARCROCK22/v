struct Box[T] {
	fixed T
mut:
	value T
	size  int
}

fn change(shared b Box[int], value int) {
	lock b {
		b.fixed = value
		b.size = 2
	}
}

fn f(value int) {
	shared b := Box[int]{}
	change(shared b, value)
	rlock b {
		println(b.fixed)
		println(b.size)
	}
	lock b {
		b.fixed = value
	}
}

fn main() {
	f(1)
}
