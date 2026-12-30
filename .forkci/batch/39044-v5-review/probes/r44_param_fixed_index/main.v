fn run(mut a [2]int) {
	f := fn [a] () int {
		return a[1]
	}
	println(f())
}

fn main() {
	mut a := [4, 5]!
	run(mut a)
}
