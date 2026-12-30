const inc = add_mut

fn add_mut(mut n []int) {
	n << 1000
}

fn grow[T](mut a []int, v T) string {
	inc(mut a)
	return '${v} ${a}'
}

fn main() {
	mut a := [1]
	println(grow(mut a, 'x'))
	println(grow(mut a, 5))
}
