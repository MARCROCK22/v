const size = 2

fn kind[A]() string {
	return A.name
}

fn main() {
	f := kind[[size]int]
	println(f())
	println(kind[[size]int]())
	println(kind[[2]int]())
}
