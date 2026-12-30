fn add_mut(mut n []int) int {
	n << 1000
	return n.len
}

fn main() {
	inc := add_mut
	mut a := [1]
	println(inc(mut a) + inc(mut a))
	println(a)
}
