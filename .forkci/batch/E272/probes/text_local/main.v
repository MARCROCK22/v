fn f[T](mut a T, b T) {
	c := a + b
	println(c)
}

fn main() {
	mut a := 'x'
	f(mut a, 'y')
	println(a)
}
