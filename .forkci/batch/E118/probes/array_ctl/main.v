fn add_mut(mut n []int) {
	n << 1000
}

fn main() {
	inc := add_mut
	mut a := [1]
	inc(mut a)
	inc(mut a)
	println(a)
}
