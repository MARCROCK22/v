fn add_mut[T](mut a []T) {
	a << a[0]
}

fn main() {
	inc := add_mut[int]
	mut a := [1]
	inc(mut a)
	println(a)
}
