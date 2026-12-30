struct Box[T] {
mut:
	value T
}

const box = Box[int]{
	value: 1
}

fn (box &Box[T]) force(value T) {
	unsafe {
		box.value = value
	}
}

fn main() {
	own := Box[int]{}
	own.force(6)
	println(own.value)
	println(box.value)
}
