type Name = string

fn grow(mut a Name, b Name) bool {
	a = a + b
	return a == b
}

fn main() {
	mut n := Name('a')
	println(grow(mut n, Name('b')))
	println(n)
}
