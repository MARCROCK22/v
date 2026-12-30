fn f[T](mut a T, b T) {
	a += b
}

fn main() {
	mut a := 'x'
	f(mut a, 'y')
	println(a)
}
