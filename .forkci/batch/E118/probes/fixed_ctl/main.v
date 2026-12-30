fn add_mut(mut n [3]int) {
	n[1] = 7
}

fn main() {
	inc := add_mut
	mut a := [1, 2, 3]!
	inc(mut a)
	println(a)
}
