struct Box[T] {
	fixed T
mut:
	value T
	size  int
}

fn f(value int) {
	mut b := Box[int]{}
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
