fn f[T](mut a T, b T) {
	a = a + b
}

fn main() {
	mut a := 1.5
	f(mut a, 2.0)
	println(a)
}
