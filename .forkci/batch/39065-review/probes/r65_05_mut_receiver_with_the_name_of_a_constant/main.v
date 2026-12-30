struct Box[T] {
mut:
	value T
}

const box = Box[int]{
	value: 1
}

fn (mut box Box[T]) set(value T) {
	box.value = value
}

fn main() {
	mut own := Box[int]{}
	own.set(5)
	println(own.value)
	println(box.value)
}
