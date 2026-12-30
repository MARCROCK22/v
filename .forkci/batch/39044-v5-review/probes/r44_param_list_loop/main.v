fn same[T](v T) T {
	return v
}

fn run(mut a []int) {
	f := fn [a] () int {
		mut t := 0
		for v in a {
			t += v
		}
		return t
	}
	println(f())
}

fn main() {
	mut a := [4, 5]
	run(mut a)
}
