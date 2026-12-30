fn f[T](mut a T, b T) T {
	return a + b
}

fn main() {
	mut a := 'x'
	println(f(mut a, 'y'))
}
