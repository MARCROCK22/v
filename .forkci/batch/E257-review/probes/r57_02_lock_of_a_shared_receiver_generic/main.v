struct Box[T] {
	fixed T
mut:
	value T
	size  int
}

fn (shared b Box[T]) set(value T) {
	lock b {
		b.fixed = value
		b.value = value
	}
}

fn f[T](value T) {
	shared b := Box[T]{}
	b.set(value)
	rlock b {
		println(b.fixed)
	}
}

fn main() {
	f(1)
}
