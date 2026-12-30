const inc = add_mut

fn add_mut(mut n []int, v ...int) {
	n << v
}

fn main() {
	mut a := [1]
	inc(mut a, 5, 6)
	inc(mut a)
	println(a)
}
