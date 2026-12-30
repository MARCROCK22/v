struct Box[T] {
	fixed T
mut:
	value T
	size  int
}

fn f[T](value T) {
	mut b := Box[T]{}
	run := fn [mut b, value] () {
		b.value = value
		b.size = 4
		println(b.value)
		println(b.size)
	}
	run()
}

fn main() {
	f(1)
}
