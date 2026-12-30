const size = 2

fn two[A, B]() string {
	return B.name
}

fn main() {
	f := two[int, [size]int]
	println(f())
	println(two[int, [size]int]())
}
