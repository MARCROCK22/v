const inc = add_mut

fn add_mut(mut n [3]int) {
	n[1] = 7
}

fn main() {
	mut a := [1, 2, 3]!
	inc(mut a)
	println(a)
}
