fn f[T](mut a T, b T) {
	println(a)
	println(b)
}

fn main() {
	mut a := 'x'
	f(mut a, 'y')
	println(a)
}
