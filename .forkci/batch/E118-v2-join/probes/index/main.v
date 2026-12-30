const inc = add_mut

fn add_mut(mut n []int) {
	n << 1000
}

fn main() {
	mut rows := [[1], [2]]
	inc(mut rows[1])
	println(rows)
}
