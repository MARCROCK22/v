const size = 2

struct Box[T] {
	value T
}

fn main() {
	a := [size]Box[int]{}
	println('${a}'.count('value: 0'))
}
