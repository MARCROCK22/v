fn show(mut a []int) {
	f := fn [mut a] () {
		println(a)
		println(a.str())
	}
	f()
}

fn main() {
	mut a := [1, 2]
	show(mut a)
}
