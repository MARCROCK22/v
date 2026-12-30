struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

fn f[T](mut a T, b T) {
	a = a + b
}

fn main() {
	mut a := Vec{1}
	f(mut a, Vec{2})
	println(a.x)
}
