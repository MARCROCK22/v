const act = same(add_mut)

fn add_mut(mut n []int) {
	n << 1000
}

fn same[T](v T) T {
	return v
}

fn main() {
	mut a := [1]
	act(mut a)
	println(a)
}
