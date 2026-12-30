fn same[T](v T) T {
	return v
}

fn run(mut a []int) {
	f := fn [a] () int {
		for i, v in a {
			println(i + v)
		}
		return a.len
	}
	println(f())
}

fn main() {
	mut a := [4, 5]
	run(mut a)
}
