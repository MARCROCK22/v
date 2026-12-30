const inc = add_mut

fn add_mut(mut n []int) {
	n << 1000
}

fn main() {
	mut a := [1]
	defer {
		println(a)
	}
	inc(mut a)
}
