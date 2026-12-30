struct Box[T] {
	fixed T
mut:
	value T
	size  int
}

fn change[T](shared b Box[T], value T) {
	lock b {
		b.fixed = value
		b.size = 2
	}
}

fn f[T](value T) {
	shared b := Box[T]{}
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
