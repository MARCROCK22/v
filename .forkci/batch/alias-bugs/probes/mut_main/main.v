type Name = string

fn grow[T](mut a T, b T) bool {
	a = a + b
	return a == b
}

fn main() {
	mut n := Name('a')
	println(grow(mut n, Name('b')))
	println(n)
}
