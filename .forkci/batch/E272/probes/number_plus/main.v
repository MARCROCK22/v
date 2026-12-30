fn f[T](mut a T, b T) {
	a = a + b
}

fn main() {
	mut a := 3
	f(mut a, 4)
	println(a)
}
