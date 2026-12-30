struct Box[T] {
	name T
}

type IntBox = Box[int]

fn main() {
	println(IntBox{ name: 3 }.name + 1)
}
