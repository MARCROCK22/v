fn same[T](v T) T {
	return v
}

fn run(mut a []int) {
	f := fn [a] () bool {
		return 4 in a
	}
	println(f())
}

fn main() {
	mut a := [4, 5]
	run(mut a)
}
