pub struct Box[T] {
pub:
	v T
}

pub type Boxed[T] = Box[T]

fn read[T](b Boxed[T]) T {
	return b.v
}

fn main() {
	println(read(Box[int]{ v: 3 }))
}
