fn show(mut n i8) {
	f := fn [mut n] () {
		old := n
		n = 5
		println(old)
		println(sizeof(n))
	}
	f()
}

fn main() {
	mut n := i8(1)
	show(mut n)
}
