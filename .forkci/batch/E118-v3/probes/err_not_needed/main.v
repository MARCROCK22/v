const size = count

fn count(n []int) int {
	return n.len
}

fn main() {
	mut a := [1]
	println(size(mut a))
}
