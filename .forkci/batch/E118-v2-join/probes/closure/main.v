const inc = add_mut

fn add_mut(mut n []int) {
	n << 1000
}

fn main() {
	mut a := [1]
	f := fn [mut a] () []int {
		inc(mut a)
		return a
	}
	println(f())
}
