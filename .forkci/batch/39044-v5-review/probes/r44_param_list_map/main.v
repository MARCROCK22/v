fn same[T](v T) T {
	return v
}

fn run(mut a []int) {
	f := fn [a] () []int {
		return a.map(it + 1)
	}
	println(f())
}

fn main() {
	mut a := [4, 5]
	run(mut a)
}
