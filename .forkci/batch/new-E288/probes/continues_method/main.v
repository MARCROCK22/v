struct Box[T] {
	value T
}

@[assert_continues]
fn (b Box[T]) check(y T) {
	assert b.value == y
}

fn main() {
	Box[int]{1}.check(2)
	println('done')
}
