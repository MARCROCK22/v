module struct_mod

// Every type here has a namesake sum type in `sum_mod`.

pub struct Any {
pub:
	n int = 7
}

pub type Choice = int | string

pub type Mixed = int | string

pub type Items = []int

pub struct Box[T] {
pub:
	value T
	size  int = 9
}
