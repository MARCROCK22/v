struct Box[T] {
mut:
	value T
}

@[unsafe]
fn (b &Box[T]) set(value T) {
	b.value = value
}

fn main() {
	box := Box[int]{}
	unsafe { box.set(4) }
	println(box.value)
}
