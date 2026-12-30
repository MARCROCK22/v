fn run(mut a [2]int) {
	f := fn [a] () [2]int {
		return a
	}
	println(f())
}

fn main() {
	mut a := [4, 5]!
	run(mut a)
}
