const inc = add_mut

fn add_mut(mut l []int) {
	l << 7
}

fn main() {
	mut l := []int{}
	inc(mut l)
	println(l)
}
