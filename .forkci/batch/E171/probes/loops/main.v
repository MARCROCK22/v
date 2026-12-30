const size = 2

struct Box[T] {
	value T
}

fn main() {
	mut a := [size]Box[int]{}
	for i, mut b in a {
		b = Box[int]{i + 3}
	}
	for i, b in a {
		println('${i} ${b.value}')
	}
}
