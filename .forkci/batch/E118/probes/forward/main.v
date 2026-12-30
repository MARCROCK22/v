const inc = add_mut

fn add_mut(mut n []int) {
	n << 1000
}

fn twice(mut a []int) {
	inc(mut a)
	inc(mut a)
}

fn main() {
	mut a := [1]
	twice(mut a)
	println(a)
}
