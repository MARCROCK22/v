fn f[T](mut a T, b T) {
	println(a.len + b.len)
}

fn main() {
	mut a := [1]
	f(mut a, [2, 3])
	println(a)
}
