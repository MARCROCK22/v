struct Box[T] {
mut:
	inner struct {
		a T
		n int
	}
}

fn f(value int) {
	mut b := Box[int]{}
	b.inner.a = value
	b.inner.n = 2
	println(b.inner.a)
	println(b.inner.n)
}

fn main() {
	f(1)
}
