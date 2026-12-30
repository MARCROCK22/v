const inc = add_mut[int]

fn add_mut[T](mut a []T) {
	a << a[0]
}

fn main() {
	mut a := [1]
	inc(mut a)
	println(a)
}
