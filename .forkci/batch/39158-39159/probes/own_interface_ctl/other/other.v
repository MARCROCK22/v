module other

pub interface Box[T] {
	get() T
}

struct Impl {
	n int = 8
}

fn (i Impl) get() int {
	return i.n
}

pub fn f() string {
	b := Box[int](Impl{})
	return b.get().str()
}
