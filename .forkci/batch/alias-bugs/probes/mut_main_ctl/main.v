fn grow[T](mut a T, b T) bool {
	a = a + b
	return a == b
}

fn main() {
	mut n := 'a'
	println(grow(mut n, 'b'))
	println(n)
}
