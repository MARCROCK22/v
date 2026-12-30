fn add_mut(mut n []int) {
	n << 1000
}

fn main() {
	inc := add_mut
	mut rows := [[1], [2]]
	inc(mut rows[1])
	println(rows)
}
