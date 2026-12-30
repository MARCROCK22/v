module struct_mod

// Every type here has a namesake in `sum_mod`, most of them a sum type.

pub struct Any {
pub:
	n int = 7
}

pub type Choice = int | string

pub type Mixed = int | string

pub type Items = []int

pub type Names = map[string]int

pub struct Box[T] {
pub:
	value T
	size  int = 9
}
